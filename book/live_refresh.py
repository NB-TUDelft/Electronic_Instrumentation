"""Reload open pages of the book quietly once a new build is published.

Every HTML build writes ``_static/live_refresh.json`` with an id of its own and
adds ``live_refresh.js`` to every page. An open page reads that file once a
minute while it is visible, and when the id changes it reloads at the next
quiet moment and scrolls back to where the reader was. That way a fix pushed
during a lab reaches the students who have the manual open.
"""

import json
import shutil
import time
from pathlib import Path

HERE = Path(__file__).parent
SCRIPT = "live_refresh.js"


def _publish(app, exception):
    if exception or app.builder.format != "html":
        return
    static = Path(app.outdir, "_static")
    static.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(HERE / SCRIPT, static / SCRIPT)
    build = {"build": str(time.time_ns())}
    (static / "live_refresh.json").write_text(json.dumps(build) + "\n", encoding="utf-8")


def setup(app):
    app.add_js_file(SCRIPT)
    app.connect("build-finished", _publish)
    return {"parallel_read_safe": True, "parallel_write_safe": True}

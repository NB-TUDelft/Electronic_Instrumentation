---
summary: >-
  How a new sphinx-typst-render release reaches the published book: the
  exact pin in requirements.txt, pyproject.toml and uv.lock, the pull
  request to main that rebuilds the site, and the timing until open pages
  and editors update.
---

# Shipping a sphinx-typst-render release

The book runs exactly the plugin release pinned with `==` in three places,
which must agree:

* `requirements.txt`, which the deploy workflow installs;
* `pyproject.toml`;
* `uv.lock`, refreshed with `uv lock --upgrade-package sphinx-typst-render`.

Do not use `>=` there. The deploy workflow restores a cached HTML build for a
branch whose files did not change, so a looser pin picks up a new release only
at some later, unrelated commit to `main`.

To ship a release:

1. In sphinx-typst-render, merge the release pull request and publish a GitHub
   release with tag `vX.Y.Z` on `main`. Its Publish workflow uploads to PyPI.
   Wait until https://pypi.org/project/sphinx-typst-render/ shows the version.
2. Here, open a pull request to `main` that changes the pin to `==X.Y.Z` in all
   three files. To try it first, push the same change to another branch: every
   branch is deployed under its own folder, with `/` in the name turned into
   `-`, for example `.../Electronic_Instrumentation/claude-live-refresh/`.
3. Merge it. The build takes a few minutes, and GitHub Pages may serve the old
   files for up to ten more minutes. Open editors then show the update bar,
   save the work, and reload once the student is idle. Count on about 5 to 15
   minutes from merge to students.

The editor and its `version.json` are at `_static/typst-editor/` on the site;
that file shows which release a deployment serves.

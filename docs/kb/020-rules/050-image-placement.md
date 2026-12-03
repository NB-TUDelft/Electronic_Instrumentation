---
summary: >-
  Standing rule: every image referenced outside a single week or section lives
  in the top-level book/images/ directory; never duplicate image files or reach
  into another week's or intro's local images/ folder.
always_read: true
---

# Image placement

Every image used in more than one teaching week, or referenced outside a single week or section folder, **must** live in the top-level **`book/images/`** directory.

## Placement rules

* **Single-week or single-section images** live in that folder's local `images/` directory (for example, `book/manuals/week5/images/` for figures used only in Week 5, `book/manuals/intros/images/` for figures used only in one intro folder, `book/miscellaneous/images/` for figures used only in `book/miscellaneous/`).
* **Shared images (top-level `book/images/`)**: as soon as an image is referenced outside one week or section (across two weeks, between an intro manual and a week manual, between two intro folders, or between a manual and an appendix), move the single canonical copy into **`book/images/`** and update every reference to point there.
* **No cross-folder reaching into local `images/` directories**: never link from one week into another week's or intro's `images/` folder (such as `../week4/images/...` or `../intros/images/...`). If you need an image from another folder, promote it to `book/images/` first and update both callers.
* **No duplicate copies**: keep one file per image across `book/`. When promoting an image to `book/images/`, remove any copies left behind in week or intro `images/` folders.

## Relative path quick reference

| Caller location | Path to `book/images/<file>` |
| --- | --- |
| `book/manuals/weekX/<manual>.ipynb` | `../../images/<file>` |
| `book/manuals/intros/<intro>.ipynb` | `../../images/<file>` |
| `book/manuals/intros/alpaca2/<page>.ipynb` | `../../../images/<file>` |
| `book/miscellaneous/appendix/<page>.ipynb` | `../../images/<file>` |

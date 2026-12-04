(function () {
  "use strict";

  const HIDE_ATTR = "data-toggle-hint-hidden";
  const TITLE_SELECTOR = ".admonition.toggle > .admonition-title";
  const WRAP_BUFFER_PX = 2;
  const UNHIDE_HYSTERESIS_PX = 2;

  let resizeObserver = null;
  let mathObserver = null;
  let hintObserver = null;
  let bodyObserver = null;
  let observedTitles = new WeakSet();
  let observedButtons = new WeakSet();
  let isMeasuring = false;
  let rafId = 0;
  let pendingTitles = new Set();
  let updateAllPending = false;

  function getDirectToggleButton(title) {
    return title.querySelector(":scope > button.toggle-button");
  }

  function syncTooltip(title, button) {
    if (title.hasAttribute(HIDE_ATTR)) {
      const hint = button.dataset.toggleHint || "";
      if (hint) {
        button.setAttribute("title", hint);
      } else {
        button.removeAttribute("title");
      }
    } else if (button.hasAttribute("title")) {
      button.removeAttribute("title");
    }
  }

  function measureButtonMetrics(title, button, cache) {
    const btnStyle = getComputedStyle(button);
    const fontKey = [
      btnStyle.fontFamily,
      btnStyle.fontSize,
      btnStyle.fontWeight,
      btnStyle.letterSpacing,
    ].join("|");

    if (cache.has(fontKey)) {
      return cache.get(fontKey);
    }

    const icon = button.querySelector(".tb-icon");
    const chevronWidth = icon ? icon.getBoundingClientRect().width : 24;
    const btnRight = parseFloat(btnStyle.right) || 8;

    const wasHidden = title.hasAttribute(HIDE_ATTR);
    const prevHint = button.dataset.toggleHint;

    const hints = new Set();
    if (typeof toggleHintShow === "string" && toggleHintShow) {
      hints.add(toggleHintShow);
    }
    if (typeof toggleHintHide === "string" && toggleHintHide) {
      hints.add(toggleHintHide);
    }
    if (prevHint) {
      hints.add(prevHint);
    }

    let fullBtnWidth = chevronWidth;
    isMeasuring = true;
    try {
      if (wasHidden) {
        title.removeAttribute(HIDE_ATTR);
      }
      for (const hint of hints) {
        button.dataset.toggleHint = hint;
        const w = button.getBoundingClientRect().width;
        if (w > fullBtnWidth) {
          fullBtnWidth = w;
        }
      }
    } finally {
      if (prevHint !== undefined) {
        button.dataset.toggleHint = prevHint;
      }
      if (wasHidden) {
        title.setAttribute(HIDE_ATTR, "true");
      }
      if (hintObserver) {
        hintObserver.takeRecords();
      }
      isMeasuring = false;
    }

    const metrics = { fullBtnWidth, chevronWidth, btnRight };
    cache.set(fontKey, metrics);
    return metrics;
  }

  function measureTitleContentWidth(title, button) {
    let firstNode = null;
    let lastNode = null;

    for (let node = title.firstChild; node; node = node.nextSibling) {
      if (node === button) {
        continue;
      }
      if (node.nodeType === Node.TEXT_NODE && !node.textContent.trim()) {
        continue;
      }
      if (!firstNode) {
        firstNode = node;
      }
      lastNode = node;
    }

    if (!firstNode || !lastNode) {
      return 0;
    }

    const range = document.createRange();
    if (firstNode.nodeType === Node.TEXT_NODE) {
      const text = firstNode.textContent;
      const leadingSpaces = text.length - text.trimStart().length;
      range.setStart(firstNode, leadingSpaces);
    } else {
      range.setStartBefore(firstNode);
    }

    if (lastNode.nodeType === Node.TEXT_NODE) {
      range.setEnd(lastNode, lastNode.textContent.trimEnd().length);
    } else {
      range.setEndAfter(lastNode);
    }

    const prevWhiteSpace = title.style.whiteSpace;
    title.style.whiteSpace = "nowrap";
    try {
      return range.getBoundingClientRect().width;
    } finally {
      title.style.whiteSpace = prevWhiteSpace;
    }
  }

  function updateTitle(title, metricsCache, rootFontSize) {
    const button = getDirectToggleButton(title);
    if (!button) {
      return;
    }

    const totalWidth = title.clientWidth;
    if (totalWidth <= 0) {
      return;
    }

    const titleStyle = getComputedStyle(title);
    const padLeft = parseFloat(titleStyle.paddingLeft) || 32;
    const { fullBtnWidth, chevronWidth, btnRight } = measureButtonMetrics(
      title,
      button,
      metricsCache
    );

    const hintGap = rootFontSize * 1.0;
    const compactGap = rootFontSize * 0.5;
    const padRightFull = Math.ceil(btnRight + fullBtnWidth + hintGap);
    const padRightCompact = Math.ceil(btnRight + chevronWidth + compactGap);

    title.style.setProperty("--ei-toggle-full-pad-right", `${padRightFull}px`);
    title.style.setProperty(
      "--ei-toggle-compact-pad-right",
      `${padRightCompact}px`
    );

    const titleWidth = measureTitleContentWidth(title, button);
    const availableWithHint = totalWidth - padLeft - padRightFull;

    // Hide "Click to show" first when the title would wrap; only if that is still
    // not enough does the browser wrap the title with chevron-only right padding.
    const isCurrentlyHidden = title.hasAttribute(HIDE_ATTR);
    const threshold = isCurrentlyHidden
      ? availableWithHint - UNHIDE_HYSTERESIS_PX
      : availableWithHint;
    const shouldHideHint = Math.ceil(titleWidth) + WRAP_BUFFER_PX > threshold;

    if (shouldHideHint !== isCurrentlyHidden) {
      if (shouldHideHint) {
        title.setAttribute(HIDE_ATTR, "true");
      } else {
        title.removeAttribute(HIDE_ATTR);
      }
    }

    syncTooltip(title, button);
  }

  function runBatch(targets) {
    const rootFontSize =
      parseFloat(getComputedStyle(document.documentElement).fontSize) || 16;
    const metricsCache = new Map();
    targets.forEach((title) => {
      if (title.isConnected) {
        updateTitle(title, metricsCache, rootFontSize);
      }
    });
  }

  function flushUpdates() {
    rafId = 0;
    if (updateAllPending) {
      updateAllPending = false;
      pendingTitles.clear();
      runBatch(document.querySelectorAll(TITLE_SELECTOR));
      return;
    }
    if (pendingTitles.size > 0) {
      const batch = Array.from(pendingTitles);
      pendingTitles.clear();
      runBatch(batch);
    }
  }

  function scheduleAll() {
    updateAllPending = true;
    if (!rafId) {
      rafId = requestAnimationFrame(flushUpdates);
    }
  }

  function scheduleTitles(titles) {
    titles.forEach((t) => pendingTitles.add(t));
    if (!rafId) {
      rafId = requestAnimationFrame(flushUpdates);
    }
  }

  function registerTitles() {
    const titles = document.querySelectorAll(TITLE_SELECTOR);
    if (titles.length === 0) {
      return false;
    }

    if (!resizeObserver && typeof ResizeObserver !== "undefined") {
      resizeObserver = new ResizeObserver((entries) => {
        const changed = [];
        for (const entry of entries) {
          changed.push(entry.target);
        }
        if (changed.length > 0) {
          scheduleTitles(changed);
        }
      });
    }

    if (!mathObserver && typeof MutationObserver !== "undefined") {
      mathObserver = new MutationObserver((mutations) => {
        const affected = new Set();
        for (const m of mutations) {
          const title =
            m.target.nodeType === Node.ELEMENT_NODE
              ? m.target.closest(".admonition-title")
              : m.target.parentElement?.closest(".admonition-title");
          if (title) {
            affected.add(title);
          }
        }
        if (affected.size > 0) {
          scheduleTitles(affected);
        }
      });
    }

    if (!hintObserver && typeof MutationObserver !== "undefined") {
      hintObserver = new MutationObserver((mutations) => {
        if (isMeasuring) {
          return;
        }
        for (const m of mutations) {
          const button = m.target;
          const title = button.parentElement;
          if (title && title.classList.contains("admonition-title")) {
            syncTooltip(title, button);
          }
        }
      });
    }

    titles.forEach((title) => {
      if (!observedTitles.has(title)) {
        observedTitles.add(title);
        if (resizeObserver) {
          resizeObserver.observe(title);
        }
        if (mathObserver && title.querySelector(".math")) {
          mathObserver.observe(title, { childList: true, subtree: true });
        }
      }

      const button = getDirectToggleButton(title);
      if (button && !observedButtons.has(button)) {
        observedButtons.add(button);
        if (hintObserver) {
          hintObserver.observe(button, {
            attributes: true,
            attributeFilter: ["data-toggle-hint"],
          });
        }
      }
    });

    runBatch(titles);
    return true;
  }

  function init() {
    registerTitles();

    // Retry once after microtask/macrotask in case togglebutton.js initialized later.
    if (document.querySelector(".admonition.dropdown:not(.toggle)")) {
      setTimeout(registerTitles, 0);
    }

    if (!bodyObserver && document.body && typeof MutationObserver !== "undefined") {
      bodyObserver = new MutationObserver(scheduleAll);
      bodyObserver.observe(document.body, {
        attributes: true,
        attributeFilter: ["class"],
      });
    }

    if (document.fonts && document.fonts.ready) {
      document.fonts.ready.then(scheduleAll);
    }

    if (window.MathJax && window.MathJax.startup && window.MathJax.startup.promise) {
      window.MathJax.startup.promise.then(scheduleAll);
    }
  }

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", init);
  } else {
    init();
  }

  window.addEventListener("load", () => {
    registerTitles();
    scheduleAll();
  });
  window.addEventListener("resize", scheduleAll);
  document.addEventListener("pjax:complete", init);
})();

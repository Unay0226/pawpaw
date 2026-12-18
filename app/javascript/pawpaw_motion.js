// pAwpAw: motion ONLY. No CSS rules, HTML changes, image changes,
// text changes, layout changes, or modifications to app interactions.
(() => {
  if (window.__pawpawMotionLoaded) return;
  window.__pawpawMotionLoaded = true;

  const motionPreference = window.matchMedia("(prefers-reduced-motion: reduce)");
  const selector = [
    "img", "h1", "h2", "h3", "h4", "h5", "h6", "p", "li",
    "dt", "dd", "figcaption", "caption", "blockquote", "th", "td",
    "a", "button", "label", "small", "span", "div", "footer"
  ].join(",");
  const excluded = [
    "script", "style", "template", "noscript", "svg",
    "[data-paw-motion-off]", ".floating-heart", ".heart-area",
    ".ppq-marquee-track", ".paw-sparkle"
  ].join(",");
  const semanticText = "h1,h2,h3,h4,h5,h6,p,dt,dd,figcaption,caption,blockquote,th,td,a,button,label,small";
  const interactive = "a,button,label,[role=button],[contenteditable=true]";
  const running = new Set();
  let observer, mutations, currentBody;
  let registered = new WeakSet(), played = new WeakSet();
  let candidates = new Set();

  function directText(el) {
    return [...el.childNodes].some(node =>
      node.nodeType === Node.TEXT_NODE && node.textContent.trim().length > 0
    );
  }

  function isTextGroup(el) {
    if (el.matches("img") || !el.textContent.trim()) return false;
    // Do not animate an entire card, gallery, form, or photo's parent.
    // Its individual words/photos will be observed instead.
    if (el.querySelector("img,video,picture,svg,form,input,textarea,select,button,a,h1,h2,h3,h4,h5,h6,p,li,dt,dd,blockquote")) return false;
    return el.matches(semanticText) || directText(el);
  }

  function eligible(el) {
    if (!(el instanceof HTMLElement) || el.closest(excluded)) return false;
    if (el.matches("img")) return true;
    if (!isTextGroup(el)) return false;
    // Avoid animating a heading AND each of its nested spans separately.
    for (let parent = el.parentElement; parent && parent !== currentBody; parent = parent.parentElement) {
      if (parent.matches(selector) && isTextGroup(parent)) return false;
    }
    return true;
  }

  function existingMotion(el) {
    // Preserve the original carousel, marquee, paw effects, hover transitions, etc.
    for (let node = el; node && node !== currentBody; node = node.parentElement) {
      const style = getComputedStyle(node);
      if (style.animationName !== "none") return true;
      if (node.getAnimations?.().some(animation =>
        !running.has(animation) &&
        (animation.playState === "running" || animation.pending)
      )) return true;
    }
    return false;
  }

  function reveal(el, delay = 0) {
    if (played.has(el) || !el.isConnected || motionPreference.matches) return;
    played.add(el);
    observer?.unobserve(el);
    candidates.delete(el);

    const style = getComputedStyle(el);
    const opacity = Number(style.opacity);
    if (style.visibility === "hidden" || style.display === "none" || !Number.isFinite(opacity) ||
        opacity <= 0 || !el.animate || existingMotion(el)) return;

    const photo = el.matches("img");
    const mobile = window.matchMedia("(max-width: 640px)").matches;
    const distance = mobile ? (photo ? 12 : 7) : (photo ? 20 : 12);
    const duration = photo ? 780 : 580;
    const from = { opacity: opacity * .18 };
    const to = { opacity };
    // 'translate' is independent of the original CSS transform. Never
    // overwrite an existing translate value (e.g. centered quiz text).
    // For clickable photos/text, only fade so the hit target stays still.
    const canTranslate = window.CSS?.supports("translate", "0 1px") &&
      style.translate === "none" && !el.closest(interactive);
    if (canTranslate) {
      from.translate = `0 ${distance}px`;
      to.translate = "0 0";
    }

    // No fill-forwards: after the entrance the EXACT original CSS wins.
    // No DOM wrappers, class additions, inline style writes, or layout changes.
    let animation;
    try {
      animation = el.animate([from, to], {
        duration,
        delay,
        easing: "cubic-bezier(.22,.72,.25,1)",
        fill: "backwards"
      });
      running.add(animation);
      animation.addEventListener("finish", () => running.delete(animation), { once: true });
      animation.addEventListener("cancel", () => running.delete(animation), { once: true });
    } catch (_) {
      // If effects aren't supported, leave the original page visible.
    }
  }

  function observe(el) {
    if (registered.has(el) || !eligible(el)) return;
    registered.add(el);
    candidates.add(el);
    observer?.observe(el);
  }

  function scan(root) {
    if (root.nodeType !== Node.ELEMENT_NODE) return;
    if (root.matches(selector)) observe(root);
    root.querySelectorAll(selector).forEach(observe);
  }

  function stop() {
    observer?.disconnect();
    mutations?.disconnect();
    observer = mutations = undefined;
    for (const animation of running) animation.cancel();
    running.clear();
    candidates.clear();
    registered = new WeakSet();
    played = new WeakSet();
    currentBody = undefined;
  }

  function start() {
    if (currentBody === document.body || !document.body || motionPreference.matches ||
        !("IntersectionObserver" in window) || !HTMLElement.prototype.animate) return;
    stop();
    currentBody = document.body;
    observer = new IntersectionObserver(entries => {
      const visible = entries
        .filter(entry => entry.isIntersecting && entry.intersectionRatio > 0)
        .sort((a, b) => a.boundingClientRect.top - b.boundingClientRect.top ||
                        a.boundingClientRect.left - b.boundingClientRect.left);
      visible.forEach((entry, index) => reveal(entry.target, Math.min(index * 45, 180)));
    }, { threshold: .01 });

    scan(currentBody);

    // When existing quizzes, posts, or Turbo Frames insert content, allow the
    // new photos/words to animate too. Never intercept clicks or submissions.
    mutations = new MutationObserver(records => {
      for (const record of records) {
        for (const node of record.addedNodes) {
          if (node.nodeType === Node.ELEMENT_NODE) scan(node);
          else if (node.nodeType === Node.TEXT_NODE && node.parentElement) observe(node.parentElement);
        }
        if (record.removedNodes.length) {
          for (const el of candidates) {
            if (!el.isConnected) {
              observer?.unobserve(el);
              candidates.delete(el);
            }
          }
        }
      }
    });
    mutations.observe(currentBody, { childList: true, subtree: true });
  }

  document.addEventListener("turbo:load", start);
  document.addEventListener("turbo:before-cache", stop);
  document.addEventListener("turbo:before-render", stop);
  window.addEventListener("pagehide", stop);
  window.addEventListener("pageshow", start);
  motionPreference.addEventListener?.("change", () => {
    stop();
    if (!motionPreference.matches) start();
  });
  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", start, { once: true });
  } else {
    start();
  }
})();
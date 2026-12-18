import { Application } from "@hotwired/stimulus"

const application = Application.start()

// Configure Stimulus development experience
application.debug = false
window.Stimulus   = application

export { application }
import "ittann"

if (!window.pawBurstReady) {
  window.pawBurstReady = true;

  document.addEventListener("pointerdown", (event) => {
    if (!event.target.closest(".ppk-answer-card")) return;
    if (matchMedia("(prefers-reduced-motion: reduce)").matches) return;

    for (let i = 0; i < 20; i++) {
      const particle = document.createElement("span");
      const angle = i / 20 * Math.PI * 2;
      const distance = 80 + Math.random() * 120;

      particle.style.cssText = `
        position: fixed;
        left: ${event.clientX}px;
        top: ${event.clientY}px;
        width: ${8 + Math.random() * 16}px;
height: ${8 + Math.random() * 16}px;
clip-path: ${[
  "polygon(50% 0%, 65% 35%, 100% 50%, 65% 65%, 50% 100%, 35% 65%, 0% 50%, 35% 35%)",
"circle(50%)",  "polygon(50% 0%, 61% 35%, 98% 35%, 68% 57%, 79% 95%, 50% 72%, 21% 95%, 32% 57%, 2% 35%, 39% 35%)"
][i % 3]};
        background: ${i % 2 === 0 ? "#F4AC45" : "#92BFB1"};
        z-index: 99999;
        pointer-events: none;
      `;

      document.body.appendChild(particle);

      particle.animate([
        { transform: "scale(0.5)", opacity: 1 },
        {
          transform: `translate(${Math.cos(angle) * distance}px,
          ${Math.sin(angle) * distance}px)`,
          opacity: 0
        }
      ], {
        duration: 700,
        easing: "ease-out"
      }).onfinish = () => particle.remove();
    }
  }, true);
}
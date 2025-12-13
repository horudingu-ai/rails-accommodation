import "@hotwired/turbo-rails"
import "controllers"

// Turbo対応イベント
document.addEventListener("turbo:load", () => {
  const toggle = document.querySelector("[data-dropdown-toggle]");
  const menuWrapper = toggle?.closest(".user-menu");

  if (!toggle || !menuWrapper) return;

  toggle.addEventListener("click", (e) => {
    e.preventDefault();
    menuWrapper.classList.toggle("open");
  });

  document.addEventListener("click", (e) => {
    if (!menuWrapper.contains(e.target)) {
      menuWrapper.classList.remove("open");
    }
  });
});

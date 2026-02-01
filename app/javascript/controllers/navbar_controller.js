import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static classes = ["active"];
  static targets = ["link"];

  connect() {
    this.updateActive();
    document.documentElement.addEventListener(
      "turbo:load",
      this.updateActive.bind(this),
    );
  }

  disconnect() {
    document.documentElement.removeEventListener(
      "turbo:load",
      this.updateActive.bind(this),
    );
  }

  updateActive() {
    const bodyActivePath = document.body.dataset.activePath;
    const currentPath = bodyActivePath || window.location.pathname;

    this.linkTargets.forEach((link) => {
      const linkPath = new URL(link.href).pathname;

      if (linkPath === currentPath) {
        link.classList.add(this.activeClass);
      } else {
        link.classList.remove(this.activeClass);
      }
    });
  }
}

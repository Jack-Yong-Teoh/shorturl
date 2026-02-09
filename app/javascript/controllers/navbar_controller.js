import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static classes = ["active"];
  static targets = ["link"];

  connect() {
    this.updateActive();
    this.onLoad = this.updateActive.bind(this);
    window.addEventListener("turbo:load", this.onLoad);
  }

  disconnect() {
    window.removeEventListener("turbo:load", this.onLoad);
  }

  updateActive() {
    const currentPath = window.location.pathname;

    this.linkTargets.forEach((link) => {
      const linkPath = new URL(link.href).pathname;
      link.classList.toggle(this.activeClass, linkPath === currentPath);
    });
  }
}

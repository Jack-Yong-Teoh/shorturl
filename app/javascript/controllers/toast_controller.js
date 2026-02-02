import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  connect() {
    setTimeout(() => {
      this.element.classList.add("toast--visible");
    }, 100);
    setTimeout(() => {
      this.close();
    }, 2500);
  }

  close() {
    this.element.classList.remove("toast--visible");
    setTimeout(() => {
      this.element.remove();
    }, 300);
  }
}

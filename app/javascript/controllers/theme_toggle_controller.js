import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  toggle() {
    const isActive = this.element.classList.toggle("is-active");
    this.element.setAttribute("aria-pressed", isActive ? "true" : "false");

    const nextTheme = isActive ? "dark" : "light";
    document.body.setAttribute("data-theme", nextTheme);
    document.documentElement.setAttribute("data-theme", nextTheme);
  }
}

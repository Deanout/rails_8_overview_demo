import { Controller } from "@hotwired/stimulus"

// Handles dropdown toggling and auto-hiding when clicking elsewhere
export default class extends Controller {
  static targets = ["menu"]

  toggle(event) {
    event.stopPropagation()
    this.menuTarget.classList.toggle("hidden")
  }

  hide() {
    this.menuTarget.classList.add("hidden")
  }
}

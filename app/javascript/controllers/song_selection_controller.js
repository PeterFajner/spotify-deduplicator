import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["checkbox", "deleteButton", "count"]

  connect() {
    this.updateCount()
  }

  toggle() {
    this.updateCount()
  }

  updateCount() {
    const checked = this.checkboxTargets.filter(cb => cb.checked)
    const count = checked.length
    this.deleteButtonTarget.disabled = count === 0
    this.countTarget.textContent = count > 0 ? `Delete (${count})` : "Delete"
  }
}

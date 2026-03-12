import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  open(event) {
    const modalId = event.currentTarget.dataset.modalId
    const modal = document.getElementById(modalId)
    if (modal) {
      modal.classList.add("active")
    }
  }

  close(event) {
    const modal = event.currentTarget.closest(".modal")
    if (modal) {
      modal.classList.remove("active")
    }
  }

  backdrop(event) {
    if (event.target === event.currentTarget) {
      event.currentTarget.classList.remove("active")
    }
  }

  stopPropagation(event) {
    event.stopPropagation()
  }
}

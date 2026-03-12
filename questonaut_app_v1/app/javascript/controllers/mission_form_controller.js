import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["frequency", "category", "difficulty"]

  selectFrequency(event) {
    this.clearSelected(event.currentTarget.parentElement, "freq-option")
    event.currentTarget.classList.add("selected")
    this.frequencyTarget.value = event.currentTarget.dataset.value
  }

  selectCategory(event) {
    this.clearSelected(event.currentTarget.parentElement, "selectable-tag")
    event.currentTarget.classList.add("selected")
    this.categoryTarget.value = event.currentTarget.dataset.value
  }

  selectDifficulty(event) {
    this.clearSelected(event.currentTarget.parentElement, "selectable-tag")
    event.currentTarget.classList.add("selected")
    this.difficultyTarget.value = event.currentTarget.dataset.value
  }

  submitEnd(event) {
    if (!event.detail.success) return
    const form = event.target
    form.reset()

    this.resetSelections()

    const modal = this.element.closest(".modal")
    if (modal) {
      modal.classList.remove("active")
    }
  }

  resetSelections() {
    this.element.querySelectorAll(".freq-option").forEach((el, index) => {
      el.classList.toggle("selected", index === 0)
    })

    this.element.querySelectorAll(".tag-options").forEach((group) => {
      group.querySelectorAll(".selectable-tag").forEach((el, index) => {
        el.classList.toggle("selected", index === 0)
      })
    })

    if (this.hasFrequencyTarget) this.frequencyTarget.value = "daily"
    if (this.hasCategoryTarget) this.categoryTarget.value = "health"
    if (this.hasDifficultyTarget) this.difficultyTarget.value = "medium"
  }

  clearSelected(container, className) {
    container.querySelectorAll(`.${className}`).forEach((el) => el.classList.remove("selected"))
  }
}

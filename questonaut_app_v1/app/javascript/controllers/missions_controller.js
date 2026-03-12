import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [
    "dashboardHeader",
    "dashboardMain",
    "dashboardSidebar",
    "habitsGrid",
    "missionErrors",
    "missionForm",
    "toast",
    "toastTitle",
    "toastMessage",
    "toastIcon"
  ]

  connect() {
    this.csrfToken = document.querySelector("meta[name='csrf-token']")?.content
    this.toastTimeout = null
  }

  async complete(event) {
    event.preventDefault()
    const url = event.currentTarget.dataset.url
    await this.request(url, "post")
  }

  async fail(event) {
    event.preventDefault()
    const url = event.currentTarget.dataset.url
    await this.request(url, "post")
  }

  async toggleArchive(event) {
    event.preventDefault()
    const url = event.currentTarget.dataset.url
    await this.request(url, "post")
  }

  async destroy(event) {
    event.preventDefault()
    const url = event.currentTarget.dataset.url
    if (!confirm("Delete this habit permanently?")) return
    await this.request(url, "delete")
  }

  edit(event) {
    event.preventDefault()
    this.showToast("✏️ Edit Mode", "Edit functionality coming soon")
  }

  async create(event) {
    event.preventDefault()
    const form = event.currentTarget
    const response = await this.request(form.action, form.method || "post", new FormData(form))

    if (response && response.ok) {
      form.reset()
      this.resetSelections(form)
      this.closeModal(form)
    }
  }

  normalizeUrl(url) {
    if (!url) return url
    if (url.includes("format=json")) return url
    const separator = url.includes("?") ? "&" : "?"
    return `${url}${separator}format=json`
  }

  async request(url, method, body = null) {
    if (!url) return null

    const normalizedUrl = this.normalizeUrl(url)

    const options = {
      method: method.toUpperCase(),
      headers: {
        Accept: "application/json",
        "X-Requested-With": "XMLHttpRequest"
      }
    }

    if (this.csrfToken) {
      options.headers["X-CSRF-Token"] = this.csrfToken
    }

    if (body) {
      options.body = body
    }

    let response = null
    let payload = null

    try {
      response = await fetch(normalizedUrl, options)
      const contentType = response.headers.get("content-type") || ""
      if (contentType.includes("application/json")) {
        payload = await response.json()
      }
    } catch (error) {
      this.showToast("⚠️ Network Error", "Please try again in a moment.")
      return response
    }

    if (payload) {
      this.applyPayload(payload)
      if (payload.toasts) {
        this.showToastQueue(payload.toasts)
      }
    }

    if (response && !response.ok && (!payload || !payload.mission_errors_html)) {
      this.showToast("⚠️ Error", "Something went wrong. Please try again.")
    }

    return response
  }

  applyPayload(payload) {
    if (payload.dashboard_header_html && this.hasDashboardHeaderTarget) {
      this.dashboardHeaderTarget.innerHTML = payload.dashboard_header_html
    }

    if (payload.dashboard_main_html && this.hasDashboardMainTarget) {
      this.dashboardMainTarget.innerHTML = payload.dashboard_main_html
    }

    if (payload.dashboard_sidebar_html && this.hasDashboardSidebarTarget) {
      this.dashboardSidebarTarget.innerHTML = payload.dashboard_sidebar_html
    }

    if (payload.habits_grid_html && this.hasHabitsGridTarget) {
      this.habitsGridTarget.innerHTML = payload.habits_grid_html
    }

    if (payload.mission_errors_html !== undefined && this.hasMissionErrorsTarget) {
      this.missionErrorsTarget.innerHTML = payload.mission_errors_html
    }
  }

  showToastQueue(toasts) {
    toasts.forEach((toast, index) => {
      const delay = index * 3200
      this.showToast(toast.title, toast.message, delay)
    })
  }

  showToast(title, message, delay = 0) {
    if (!this.hasToastTarget) return

    window.setTimeout(() => {
      if (this.hasToastTitleTarget) this.toastTitleTarget.textContent = title
      if (this.hasToastMessageTarget) this.toastMessageTarget.textContent = message
      this.toastTarget.classList.add("show")

      if (this.toastTimeout) {
        clearTimeout(this.toastTimeout)
      }

      this.toastTimeout = window.setTimeout(() => {
        this.toastTarget.classList.remove("show")
      }, 3000)
    }, delay)
  }

  resetSelections(form) {
    const freqOptions = form.querySelectorAll(".freq-option")
    freqOptions.forEach((option) => {
      option.classList.toggle("selected", option.dataset.value === "daily")
    })

    const tagGroups = form.querySelectorAll(".tag-options")
    if (tagGroups[0]) {
      tagGroups[0].querySelectorAll(".selectable-tag").forEach((tag) => {
        tag.classList.toggle("selected", tag.dataset.value === "health")
      })
    }
    if (tagGroups[1]) {
      tagGroups[1].querySelectorAll(".selectable-tag").forEach((tag) => {
        tag.classList.toggle("selected", tag.dataset.value === "medium")
      })
    }

    const frequencyField = form.querySelector("input[name='habit[frequency]']")
    const categoryField = form.querySelector("input[name='habit[category]']")
    const difficultyField = form.querySelector("input[name='habit[difficulty]']")

    if (frequencyField) frequencyField.value = "daily"
    if (categoryField) categoryField.value = "health"
    if (difficultyField) difficultyField.value = "medium"
  }

  closeModal(form) {
    const modal = form.closest(".modal")
    if (modal) {
      modal.classList.remove("active")
    }
  }
}

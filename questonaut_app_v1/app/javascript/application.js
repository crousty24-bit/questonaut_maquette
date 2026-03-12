import "@hotwired/turbo-rails"
import "controllers"

const createStars = () => {
  const container = document.getElementById("stars")
  if (!container || container.dataset.ready) return

  container.dataset.ready = "true"
  for (let i = 0; i < 100; i += 1) {
    const star = document.createElement("div")
    star.className = "star"
    star.style.left = `${Math.random() * 100}%`
    star.style.top = `${Math.random() * 100}%`
    star.style.animationDelay = `${Math.random() * 3}s`
    container.appendChild(star)
  }
}

window.addEventListener("turbo:load", () => {
  createStars()
})

import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  connect() {
    this.boundClick = this.handleClick.bind(this)
    this.element.addEventListener("click", this.boundClick)
    this.boundKeydown = this.handleKeydown.bind(this)
  }

  disconnect() {
    this.element.removeEventListener("click", this.boundClick)
    this.closeOverlay()
  }

  handleClick(e) {
    const figure = e.target.closest("figure.wiki-figure[data-lightbox]")
    if (!figure) return
    const img = figure.querySelector("img")
    if (!img) return
    e.preventDefault()
    this.openOverlay(img.src, figure.querySelector("figcaption")?.textContent || "")
  }

  openOverlay(src, caption) {
    this.closeOverlay()

    this.overlay = document.createElement("div")
    this.overlay.className = "wiki-lightbox-overlay"

    const close = document.createElement("button")
    close.className = "wiki-lightbox-close"
    close.textContent = "\u00d7"
    close.type = "button"

    const img = document.createElement("img")
    img.src = src
    img.className = "wiki-lightbox-img"

    this.overlay.appendChild(close)
    this.overlay.appendChild(img)

    if (caption) {
      const cap = document.createElement("div")
      cap.className = "wiki-lightbox-caption"
      cap.textContent = caption
      this.overlay.appendChild(cap)
    }

    this.overlay.addEventListener("click", (e) => {
      if (e.target === this.overlay || e.target === close) this.closeOverlay()
    })

    document.addEventListener("keydown", this.boundKeydown)
    document.body.appendChild(this.overlay)
    document.body.style.overflow = "hidden"
  }

  closeOverlay() {
    if (!this.overlay) return
    document.removeEventListener("keydown", this.boundKeydown)
    this.overlay.remove()
    this.overlay = null
    document.body.style.overflow = ""
  }

  handleKeydown(e) {
    if (e.key === "Escape") {
      e.preventDefault()
      this.closeOverlay()
    }
  }
}

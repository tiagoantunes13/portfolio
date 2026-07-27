import { Controller } from "@hotwired/stimulus"

// Opens a gallery screenshot full-screen in a native <dialog>, which gives us
// Escape-to-close and focus trapping without writing either. The dialog markup
// is server-rendered; this only swaps the src and toggles it open.
export default class extends Controller {
  static targets = ["dialog", "image"]

  open({ params }) {
    this.imageTarget.src = params.src
    this.imageTarget.alt = params.alt || ""
    this.dialogTarget.showModal()
    document.body.style.overflow = "hidden"
  }

  close() {
    this.dialogTarget.close()
  }

  // Clicking the backdrop closes. The dialog fills the viewport, so compare
  // against the image itself rather than the dialog's own bounding box.
  backdropClose(event) {
    if (event.target === this.imageTarget) return
    this.close()
  }

  // Fires for every close path, including Escape, so scroll is always restored.
  closed() {
    document.body.style.overflow = ""
    this.imageTarget.src = ""
  }

  disconnect() {
    document.body.style.overflow = ""
  }
}

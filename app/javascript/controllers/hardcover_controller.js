import { Controller } from "@hotwired/stimulus"

// Fills the new-book form from a Hardcover search result. Each result button
// carries data-hardcover-* attributes; clicking it copies them into the form
// fields (targets) and stashes the cover URL for the server to download.
export default class extends Controller {
  static targets = [
    "title", "author", "year", "genres", "themes", "description",
    "coverUrl", "coverPreview", "coverPreviewWrap", "query"
  ]

  // Debounced live search: submit the search form a beat after typing stops.
  search(event) {
    const form = event.target.closest("form")
    clearTimeout(this.searchTimer)
    this.searchTimer = setTimeout(() => form.requestSubmit(), 300)
  }

  fill(event) {
    const data = event.currentTarget.dataset

    this.set("title", data.hardcoverTitle)
    this.set("author", data.hardcoverAuthor)
    this.set("year", data.hardcoverYear)
    this.set("genres", data.hardcoverGenres)
    this.set("themes", data.hardcoverThemes)
    this.set("description", data.hardcoverDescription)

    if (this.hasCoverUrlTarget) this.coverUrlTarget.value = data.hardcoverCover || ""

    if (this.hasCoverPreviewTarget && this.hasCoverPreviewWrapTarget) {
      if (data.hardcoverCover) {
        this.coverPreviewTarget.src = data.hardcoverCover
        this.coverPreviewWrapTarget.classList.remove("hidden")
      } else {
        this.coverPreviewWrapTarget.classList.add("hidden")
      }
    }

    this.clearSearch()
    this.element.scrollIntoView({ behavior: "smooth", block: "start" })
  }

  // Reset the search input and results after a pick.
  clearSearch() {
    clearTimeout(this.searchTimer)
    if (this.hasQueryTarget) this.queryTarget.value = ""
    const frame = document.getElementById("hardcover_results")
    if (frame) frame.innerHTML = ""
  }

  set(name, value) {
    const target = `${name}Target`
    const has = `has${name.charAt(0).toUpperCase()}${name.slice(1)}Target`
    if (this[has]) this[target].value = value || ""
  }
}

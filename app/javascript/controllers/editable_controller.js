import { Controller } from "@hotwired/stimulus"

// Toggles between a read-only "view" and an inline "form". Reusable anywhere:
//   <div data-controller="editable">
//     <div data-editable-target="view"> … <button data-action="editable#edit">Edit</button></div>
//     <div data-editable-target="form" class="hidden"> …<button data-action="editable#cancel">Cancel</button></div>
//   </div>
export default class extends Controller {
  static targets = ["view", "form"]

  edit() {
    this.viewTarget.classList.add("hidden")
    this.formTarget.classList.remove("hidden")
    const input = this.formTarget.querySelector("input, textarea")
    if (input) {
      input.focus()
      const end = input.value.length
      input.setSelectionRange?.(end, end)
    }
  }

  cancel() {
    this.formTarget.classList.add("hidden")
    this.viewTarget.classList.remove("hidden")
  }
}

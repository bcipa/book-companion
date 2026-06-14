import { Controller } from "@hotwired/stimulus"

// Submits the form as soon as a control changes.
//   <%= form_with ..., data: { controller: "autosubmit", action: "change->autosubmit#submit" } %>
export default class extends Controller {
  submit() {
    this.element.requestSubmit()
  }
}

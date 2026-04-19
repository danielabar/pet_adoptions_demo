import { Controller } from "@hotwired/stimulus"

// FileInputController — Display individual filenames for multi-file inputs.
//
// WHY THIS EXISTS:
// The native <input type="file" multiple> has a browser-controlled label that behaves
// inconsistently depending on how many files the user selects:
//
//   - 1 file selected  → label shows the filename, e.g. "cleo_1.jpg"
//   - 2+ files selected → label shows a generic count, e.g. "2 files"
//
// This is because the input's `value` property only reflects the first selected file.
// The full list is available via the `HTMLInputElement.files` (FileList) property, but
// the native label never uses it — browsers just show a summary count instead.
//
// See MDN for details on this behavior:
//   https://developer.mozilla.org/en-US/docs/Web/HTML/Element/input/file#unique_file_type_specifiers
//   "When multiple is specified, [...] the text [next to the button] will say something like '3 files selected'."
//
// And for accessing the full file list via the files property:
//   https://developer.mozilla.org/en-US/docs/Web/API/File_API/Using_files_from_web_applications#getting_information_about_selected_files
//
// This controller solves the problem by reading the full FileList on every change event
// and rendering each filename as a styled pill/badge below the input — giving users
// clear confirmation of exactly which files they picked, regardless of count.
//
// TARGETS:
//   input  — The <input type="file" multiple> element. Used to read its `files` property
//            (the FileList) whenever the user makes a selection.
//   list   — A container <div> where the filename pills are rendered. Cleared and
//            rebuilt on every change so it always reflects the current selection.
//
// USAGE:
//   <div data-controller="file-input">
//     <input type="file" multiple
//            data-file-input-target="input"
//            data-action="change->file-input#updateFileList">
//     <div data-file-input-target="list" class="flex flex-wrap gap-2 mt-2"></div>
//   </div>
//
export default class extends Controller {
  static targets = ["input", "list"]

  updateFileList() {
    const files = this.inputTarget.files
    this.listTarget.innerHTML = ""

    if (files.length === 0) return

    Array.from(files).forEach((file) => {
      const span = document.createElement("span")
      span.className = "inline-flex items-center gap-1 px-2.5 py-1 rounded-md bg-blue-50 text-blue-700 text-sm font-medium"
      span.textContent = file.name
      this.listTarget.appendChild(span)
    })
  }
}

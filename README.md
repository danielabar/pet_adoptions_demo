# Pet Adoptions Demo

Companion Rails app for a blog post about using Stimulus to customize the file input to display all selected filenames.

Demonstrates using a Stimulus controller to display individual filenames when multiple files are selected via `<input type="file" multiple>`, since browsers only show a generic count (e.g. "2 files") by default.

## Stack

Rails 8.0.5, Ruby 3.4.2, SQLite, Tailwind CSS, Stimulus, Active Storage

## Setup

```bash
bin/setup
```

## The Interesting Part

- **Stimulus controller:** `app/javascript/controllers/file_input_controller.js`
- **Form wiring:** `app/views/pets/_form.html.erb` (the "Add photos" section)

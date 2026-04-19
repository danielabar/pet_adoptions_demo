# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Pet Adoptions Demo — a Rails 8.0.5 app (Ruby 3.4.2) for managing pet adoption listings. Uses SQLite, Propshaft, Importmap, Tailwind CSS, Hotwire (Turbo + Stimulus).

## Common Commands

- **Dev server:** `bin/dev` (runs Rails server + Tailwind watcher via Procfile.dev)
- **Rails server only:** `bin/rails server`
- **Tests:** `bundle exec rspec`
- **Single test file:** `bundle exec rspec spec/models/pet_spec.rb`
- **Single test by line:** `bundle exec rspec spec/models/pet_spec.rb:5`
- **Lint:** `bin/rubocop`
- **Lint with auto-fix:** `bin/rubocop -A`
- **DB setup:** `bin/rails db:create db:migrate`
- **DB reset:** `bin/rails db:reset`

## Architecture

Single-resource CRUD app centered on `Pet` (name, breed, age, description) with Active Storage photo attachments (`has_many_attached :photos`). Scaffold-generated controller at `PetsController` with standard RESTful actions. Root route points to `pets#index`.

## Testing

Uses RSpec with FactoryBot, Faker, Shoulda Matchers, and Capybara for system tests. Factories are in `spec/factories/`. Tests use transactional fixtures (no database cleaner needed).

## Linting

RuboCop configured via `rubocop-rails-omakase` base style. Additional cops: `rubocop-rspec`, `rubocop-performance`, `rubocop-thread_safety`, `rubocop-factory_bot`, `rubocop-capybara`.

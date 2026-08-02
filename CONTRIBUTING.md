# Contributing

Thank you for helping improve Sinatra API Template. This project is both a
reusable API starting point and a teaching example, so changes should remain
clear, focused, and easy to explain.

## Getting Started

Fork and clone the repository, then run:

```sh
bin/setup
```

Start the API with:

```sh
bin/server
```

The application will be available at `http://localhost:4567` by default.

## Development Workflow

Use Red-Green-Refactor when changing application behavior:

1. Add a focused example that describes the desired behavior.
2. Run the example and confirm it fails for the expected reason.
3. Add the smallest implementation needed to make it pass.
4. Refactor while keeping the test suite green.
5. Run all project checks.

Run an individual spec while developing:

```sh
bundle exec rspec spec/sinatra_api_template/api_spec.rb
```

Run the complete quality suite before submitting a change:

```sh
bin/check
```

This runs the specs, RuboCop, Sorbet, and Tapioca RBI verification.

## Code Organization

- Put HTTP routes and request concerns in
  `lib/sinatra_api_template/api.rb`.
- Put request specs under `spec/sinatra_api_template`.
- Keep business rules separate from HTTP-specific code as the application
  grows.
- Add Sorbet signatures where they clarify inputs and return values.
- Keep generated gem RBIs under `sorbet/rbi/gems` committed.
- Regenerate gem RBIs after dependency changes with
  `bundle exec tapioca gem`.

## Style

Follow the rules in `.rubocop.yml`. Check style with:

```sh
bundle exec rubocop
```

Prefer names that describe behavior. Comments should explain why a decision
was made rather than restating what the code does.

## Commits and Pull Requests

Keep commits small and focused. Use an imperative subject that describes the
change, for example:

```text
Add deployment evaluation endpoint
```

A pull request should include:

- A concise description of the change
- The reason for the change
- Tests for new or changed behavior
- Any documentation affected by the change

Do not include editor settings, temporary files, credentials, or unrelated
changes.

## Reporting Problems

When reporting a problem, include:

- The behavior you expected
- The behavior you observed
- Steps that reproduce the problem
- Your Ruby version
- Relevant error output

Never include passwords, API keys, tokens, or other secrets.

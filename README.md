# Sinatra API Template

A small, typed starting point for building JSON APIs with Ruby and Sinatra.

This project is intended to serve two purposes:

1. Provide a reusable foundation for new API services.
2. Provide a teaching example for building and testing Ruby APIs.

It will also support a future article that walks through the design and
development of a Sinatra API from the first test to a working service.

## What This Project Demonstrates

- Defining JSON endpoints with Sinatra
- Describing and contract-testing endpoints with OpenAPI
- Developing API behavior with RSpec and Rack::Test
- Applying gradual static typing with Sorbet
- Generating third-party type definitions with Tapioca
- Enforcing consistent style with RuboCop
- Combining common development checks with Rake
- Organizing a small API so it can grow without starting as a large framework

The current application exposes domain-neutral health and version endpoints.
Additional examples can be added incrementally using a Red-Green-Refactor
workflow.

## Technology

- Ruby 4.0.6
- Sinatra
- Puma
- RSpec
- Rack::Test
- OpenAPI 3.1 and openapi_first
- Sorbet and `sorbet-runtime`
- Tapioca
- RuboCop
- Rake

## Getting Started

Clone the repository and install its dependencies:

```sh
git clone git@github.com:briancolfer/sinatra_api_template.git
cd sinatra_api_template
bin/setup
```

The Ruby version expected by the project is recorded in `.ruby-version`.

## Configuration

The application can be configured for local development with environment
variables. Copy the example file:

```sh
cp .env.example .env
```

The example defines:

```dotenv
APP_ENV=development
PORT=4567
```

- `APP_ENV` selects Sinatra's `development`, `test`, or `production`
  environment.
- `PORT` selects the port used by `bin/server`.

The server script loads `.env` when the file exists. Local `.env` files are
ignored by Git and must not contain values that should be committed. Keep
`.env.example` current when adding configuration, but use placeholder values
instead of credentials. In deployed environments, inject variables through
the deployment platform rather than relying on a local `.env` file.

## Running the API

Start the Sinatra application:

```sh
bin/server
```

The script starts Puma with the Rack application defined in `config.ru`.
Sinatra listens on port `4567` by default. In another terminal, check the
service:

```sh
curl http://localhost:4567/health
```

Example response:

```json
{
  "status": "okay"
}
```

Application release information is available separately:

```sh
curl http://localhost:4567/version
```

```json
{
  "version": "2026.1"
}
```

See [Observability](docs/observability.md) for the scope and design assumptions
behind these operational endpoints.

## Running the Tests

Run the request specs:

```sh
bundle exec rspec
```

For descriptive output:

```sh
bundle exec rspec --format documentation
```

Rack::Test exercises the Sinatra application in-process, so the server does
not need to be running while the specs execute.

The request specs also validate requests and responses against
`openapi/v1.yaml`. The test suite fails when the implementation does not
conform to the documented contract or when a documented operation or response
is not covered.

## OpenAPI Contract

The versioned API contract is maintained in:

```text
openapi/v1.yaml
```

The `v1` contract version identifies the consumer API contract and is separate
from the application release identifier returned by `/version`. Operational
endpoints such as `/health` and `/version` remain unversioned so monitoring and
deployment integrations are not coupled to a consumer API version.

Update the OpenAPI description in the same change as any externally observable
endpoint behavior. For each endpoint, document its request, successful
responses, error responses, and JSON schemas, then cover those operations and
responses with request specs.

## Code Quality and Type Checking

Run RuboCop:

```sh
bundle exec rubocop
```

Run Sorbet:

```sh
bundle exec srb tc
```

Verify that the generated gem RBIs are current:

```sh
bundle exec tapioca gem --verify
```

Regenerate gem RBIs after changing dependencies:

```sh
bundle exec tapioca gem
```

Sorbet checks the application's Ruby types. Tapioca generates RBI files that
describe gems and other Ruby behavior that Sorbet cannot infer directly. The
generated files under `sorbet/rbi` are part of the project's type-checking
inputs and should be committed.

## Rake Tasks

The project provides shortcuts for its common checks:

```sh
bundle exec rake spec
bundle exec rake rubocop
bundle exec rake types:check
bundle exec rake types:verify_rbis
bundle exec rake types:generate_rbis
```

Run the full suite:

```sh
bundle exec rake check
```

The default Rake task also runs the full suite:

```sh
bundle exec rake
```

For convenience, the complete suite can also be run with:

```sh
bin/check
```

Running checks separately is useful when diagnosing a failure because it
identifies whether the problem comes from the tests, style rules, application
types, or generated RBIs.

## Project Structure

```text
.
├── .env.example
├── .github
│   └── workflows
│       └── ci.yml
├── bin
│   ├── check
│   ├── server
│   └── setup
├── config.ru
├── CONTRIBUTING.md
├── docs
│   └── observability.md
├── Gemfile
├── LICENSE
├── openapi
│   └── v1.yaml
├── Rakefile
├── lib
│   ├── sinatra_api_template.rb
│   └── sinatra_api_template
│       ├── api.rb
│       └── version.rb
├── sorbet
│   ├── config
│   └── rbi
└── spec
    ├── spec_helper.rb
    └── sinatra_api_template
        └── api_spec.rb
```

- `lib/sinatra_api_template/api.rb` defines the HTTP API.
- `openapi/v1.yaml` defines the versioned API contract.
- `lib/sinatra_api_template/version.rb` defines the application version.
- `spec/sinatra_api_template/api_spec.rb` contains request-level examples.
- `sorbet/config` configures the Sorbet type checker.
- `sorbet/rbi` contains type definitions used by Sorbet.

## Development Workflow

This repository is designed to make the TDD cycle visible:

1. **Describe:** update the OpenAPI contract for externally observable
   behavior.
2. **Red:** write a focused request spec that describes one API behavior.
3. **Green:** add the smallest implementation that makes the example pass.
4. **Refactor:** improve naming and design while the test protects the
   behavior.
5. Run the style, contract, and type checks.
6. Commit one understandable change.

Keeping each step small makes the project useful for teaching, review, and
experimentation.

## Teaching Direction

Future examples can build on this foundation to demonstrate:

- Request validation and consistent JSON errors
- Service objects for business logic
- Resource creation and retrieval endpoints
- Filtering, sorting, and pagination
- Configuration and environment variables
- Structured logging and observability
- Authentication and authorization
- Unit, request, and integration test boundaries
- Containerization and deployment

Each feature should be introduced through a failing example, a minimal
implementation, and a deliberate refactoring step.

## Status

This is an evolving template and teaching project. Its current scope is
intentionally small so that architectural decisions remain visible as new API
features are added.

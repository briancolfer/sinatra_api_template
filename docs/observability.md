# Observability

This document defines the intent and scope of the template's operational
endpoints. It records assumptions that are not apparent from the OpenAPI
schemas alone.

## Operational Endpoints

The service exposes two unversioned operational endpoints:

| Endpoint | Purpose |
| --- | --- |
| `GET /health` | Report whether the application process can serve requests. |
| `GET /version` | Report the deployed application release identifier. |

These endpoints are outside the `/api/vN` namespace so monitoring and
deployment integrations are not coupled to a consumer API contract version.
The application release returned by `/version` is separate from the consumer
API version.

## Health Scope

`GET /health` is a service-level process check. The template assumes that all
supported API versions run in the same application process and share the same
operational dependencies. Under that assumption, separate health checks for
individual API versions would report the same process state and would not add
useful information.

The health check intentionally does not request every API path. Endpoint
correctness and service health are different concerns:

- Many API paths require authentication, parameters, or request bodies, so
  there is no single representative request for each path.
- Exercising write endpoints could create side effects.
- Calling every route on each health probe would make a frequently polled
  endpoint slow and could create unnecessary load.
- A route can contain a contract or business-logic defect while the service
  remains healthy enough to serve other requests.
- Adding or removing an API version should not require reconfiguring load
  balancers or container health probes.

Route availability and contract behavior belong in request tests, OpenAPI
contract tests, and, when needed, external synthetic monitoring. Those checks
can exercise representative consumer workflows without changing the meaning
or cost of `/health`.

If API versions later run on independent infrastructure or acquire distinct
critical dependencies, the application should introduce explicit readiness or
component checks. It should not silently change `/health` from a process check
into a collection of API workflow tests.

## Health Response

A healthy process returns HTTP `200` with:

```json
{
  "status": "okay"
}
```

The endpoint should remain fast, deterministic, and free of business
operations or expensive dependency checks.

The current endpoint acts as a simple process-level health check. If the
application later needs to distinguish liveness from readiness, add a
dedicated readiness endpoint such as `/health/ready` and document which
dependencies it evaluates.

## Version Response

`GET /version` returns HTTP `200` with:

```json
{
  "version": "2026.1"
}
```

The response should expose only the release information needed to identify a
deployment. It should not reveal credentials, configuration values, internal
hostnames, or dependency details.

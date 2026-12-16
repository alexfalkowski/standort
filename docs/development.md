# 🛠️ Development

Start with the [README quickstart](../README.md#-quickstart) to install
dependencies and build the service. With `air` installed, run `make dev` to
rebuild and restart the server automatically using the development config.
Run `make help` for the full command list.

## 🎨 Formatting and linting

```sh
make format
make lint
```

To apply automatic lint fixes where available, run `make fix-lint`.

## 🧪 Go tests

```sh
make specs
```

`make specs` requires `gotestsum`.

## 🧩 Feature tests and benchmarks

The Ruby harness uses [test/nonnative.yml](../test/nonnative.yml) and writes
logs, coverage, and reports under `test/reports/`. It starts and stops
`../standort server -config file:.config/server.yaml` from `test/`. Leave
ports `11000` and `12000` free before running it.

```sh
make features
make benchmarks
```

Use a feature target to run one RPC over both HTTP and gRPC, or to check
service health and metrics.

| Target | Scenarios |
| --- | --- |
| `make features-get-location-by-ip` | v1 `GetLocationByIP` |
| `make features-get-location-by-lat-lng` | v1 `GetLocationByLatLng` |
| `make features-get-location` | v2 `GetLocation` |
| `make features-lookup-locations` | v2 `LookupLocations` |
| `make features-get-lookup-assets` | v2 `GetLookupAssets` |
| `make features-service` | Scenarios outside the RPC groups, including health and metrics |

Use `make features-http` or `make features-grpc` to select one transport.
To select a specific file, pass a path relative to `test/`.

```sh
make features feature=features/v2/get-location.feature tags=@grpc
make benchmarks feature=features/v2/transport/http/benchmark.feature
```

## 🛡️ Security checks

Run `make sec` to run both `govulncheck -show verbose -test ./...` and the
Trivy repository scan. Run `make trivy-repo` for the Trivy scan alone.

## ✅ CI parity

After initializing submodules, run the main validation sequence locally.

```sh
make dep
make lint
make proto-breaking
make proto-stale
make sec
make features
make benchmarks
make analyse
make coverage
```

Use `make specs` for focused Go testing. In CircleCI, the six feature targets
run in parallel. Each job stores its test reports and stages its Go coverage
profiles in a separate workspace directory. The coverage job waits for all six
feature jobs and the benchmark job, then combines the profiles and uploads the
report to Codecov. See the [CircleCI workflow](../.circleci/config.yml).

## 🧬 Protobuf generation

The service definitions live in [v1](../api/standort/v1/service.proto) and
[v2](../api/standort/v2/service.proto). Edit the source definitions and use
Buf to lint, format, and regenerate the Go and Ruby protobuf and gRPC files.

```sh
make proto-lint
make proto-format
make proto-generate
```

The [generation config](../api/buf.gen.yaml) writes Go files alongside the
schemas and Ruby files under `test/lib/`. When renaming or deleting a
`.proto` file, remove the orphaned Go and Ruby outputs in the same change.

```sh
make proto-breaking
make proto-stale
```

`make proto-breaking` requires network access to compare against the
`master` branch on GitHub. `make proto-stale` regenerates the outputs and
fails if any tracked file in the repository has unstaged changes. Generation uses
Buf remote plugins, so `make proto-generate` and `make proto-stale` may
require network access.

## 🗂️ Repository layout

- [main.go](../main.go) registers the server command. [internal/cmd](../internal/cmd)
  wires the service modules.
- [internal/config](../internal/config) composes the service configuration.
  [internal/health](../internal/health) registers health checks and observers.
- [internal/location](../internal/location) implements IP and point lookups.
  [internal/api](../internal/api) implements the v1 and v2 transports.
- [assets](../assets) holds the embedded lookup datasets.
  [api](../api) holds the protobuf definitions and Buf configuration.
- [test](../test) holds the Ruby harness and sample configuration.
  `vendor/` holds vendored Go dependencies.

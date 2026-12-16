include bin/build/make/help.mak
COVERAGE_WORKSPACE := /tmp/standort-reports
include bin/build/make/grpc.mak
include bin/build/make/git.mak
include bin/build/make/claude.mak
include bin/build/make/codex.mak

.PHONY: features-get-location-by-ip features-get-location-by-lat-lng features-get-location \
	features-lookup-locations features-get-lookup-assets features-service features-http features-grpc

# Run GetLocationByIP features over HTTP and gRPC.
features-get-location-by-ip:
	@$(MAKE) features tags="@get-location-by-ip"

# Run GetLocationByLatLng features over HTTP and gRPC.
features-get-location-by-lat-lng:
	@$(MAKE) features tags="@get-location-by-lat-lng"

# Run GetLocation features over HTTP and gRPC.
features-get-location:
	@$(MAKE) features tags="@get-location"

# Run LookupLocations features over HTTP and gRPC.
features-lookup-locations:
	@$(MAKE) features tags="@lookup-locations"

# Run GetLookupAssets features over HTTP and gRPC.
features-get-lookup-assets:
	@$(MAKE) features tags="@get-lookup-assets"

# Run feature scenarios outside the RPC groups, including health and metrics.
features-service:
	@$(MAKE) features tags="not (@get-location-by-ip or @get-location-by-lat-lng or @get-location or @lookup-locations or @get-lookup-assets)"

# Run HTTP-tagged Cucumber features.
features-http:
	@$(MAKE) features tags="@http"

# Run gRPC-tagged Cucumber features.
features-grpc:
	@$(MAKE) features tags="@grpc"

# Download and check the embedded lookup assets.
update-lookup-assets:
	@scripts/update-lookup-assets

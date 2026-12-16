@get-lookup-assets
Feature: Get v2 lookup assets

  Scenario Outline: Get lookup asset descriptions with <transport>
    When I request lookup assets with <transport>
    Then I should receive lookup assets with <transport>:
      | name          | checksum_algorithm |
      | geoip2.mmdb   | sha256             |
      | earth.geojson | sha256             |

    @http
    Examples: HTTP
      | transport |
      | HTTP      |

    @grpc
    Examples: gRPC
      | transport |
      | gRPC      |

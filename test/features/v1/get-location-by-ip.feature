@get-location-by-ip
Feature: Get a v1 location by IP address

  Scenario Outline: Get a location by a valid IP address with <transport>
    When I request a location by IP address with <transport>:
      | ip | <ip> |
    Then I should receive a valid location by IP adress with <transport>:
      | country   | <country>   |
      | continent | <continent> |

    @http
    Examples: HTTP
      | transport | ip             | country | continent |
      | HTTP      | 95.91.246.242  | DE      | EU        |
      | HTTP      | 45.128.199.236 | NL      | EU        |
      | HTTP      | 154.6.22.65    | US      | NA        |

    @grpc
    Examples: gRPC
      | transport | ip             | country | continent |
      | gRPC      | 95.91.246.242  | DE      | EU        |
      | gRPC      | 45.128.199.236 | NL      | EU        |
      | gRPC      | 154.6.22.65    | US      | NA        |

  Scenario Outline: Report an invalid or unknown IP address with <transport>
    When I request a location by IP address with <transport>:
      | ip | <ip> |
    Then I should receive a not found response with <transport>

    @http
    Examples: HTTP
      | transport | ip        |
      | HTTP      | 0.0.0.0   |
      | HTTP      | test      |
      | HTTP      | <test>    |
      | HTTP      | 154.6     |
      | HTTP      | 192.0.2.1 |
      | HTTP      |           |

    @grpc
    Examples: gRPC
      | transport | ip        |
      | gRPC      | 0.0.0.0   |
      | gRPC      | test      |
      | gRPC      | <test>    |
      | gRPC      | 154.6     |
      | gRPC      | 192.0.2.1 |

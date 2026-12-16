@get-location-by-lat-lng
Feature: Get a v1 location by latitude and longitude

  Scenario Outline: Get a location by valid coordinates with <transport>
    When I request a location by latitude and longitude with <transport>:
      | latitude  | <latitude>  |
      | longitude | <longitude> |
    Then I should receive a valid location by latitude and longitude with <transport>:
      | country   | <country>   |
      | continent | <continent> |

    @http
    Examples: HTTP
      | transport | latitude   | longitude  | country | continent |
      | HTTP      | 52.520008  | 13.404954  | DE      | EU        |
      | HTTP      | 52.377956  | 4.897070   | NL      | EU        |
      | HTTP      | 43.000000  | -75.000000 | US      | NA        |
      | HTTP      | -79.843222 | 35.885455  | AQ      | AN        |

    @grpc
    Examples: gRPC
      | transport | latitude   | longitude  | country | continent |
      | gRPC      | 52.520008  | 13.404954  | DE      | EU        |
      | gRPC      | 52.377956  | 4.897070   | NL      | EU        |
      | gRPC      | 43.000000  | -75.000000 | US      | NA        |
      | gRPC      | -79.843222 | 35.885455  | AQ      | AN        |

  Scenario Outline: Report invalid or unmatched coordinates with <transport>
    When I request a location by latitude and longitude with <transport>:
      | latitude  | <latitude>  |
      | longitude | <longitude> |
    Then I should receive a not found response with <transport>

    @http
    Examples: HTTP
      | transport | latitude   | longitude |
      | HTTP      | 90         | 180       |
      | HTTP      | 91         | 10        |
      | HTTP      | 10         | 181       |
      | HTTP      | -49.303721 | 69.122136 |

    @grpc
    Examples: gRPC
      | transport | latitude   | longitude |
      | gRPC      | 90         | 180       |
      | gRPC      | 91         | 10        |
      | gRPC      | 10         | 181       |
      | gRPC      | nan        | 10        |
      | gRPC      | 10         | inf       |
      | gRPC      | -49.303721 | 69.122136 |

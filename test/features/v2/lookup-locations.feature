@lookup-locations
Feature: Look up v2 locations in batches

  Scenario Outline: Look up locations in a batch with <transport>
    When I lookup locations with <transport>:
      | lookup             | kind | ip            | latitude  | longitude |
      | German IP address  | ip   | 95.91.246.242 |           |           |
      | Netherlands point  | geo  |               | 52.377956 | 4.897070  |
      | unknown IP address | none | 192.0.2.1     |           |           |
    Then I should receive batch locations with <transport>:
      | lookup             | kind | country | continent | code |
      | German IP address  | ip   | DE      | EU        |      |
      | Netherlands point  | geo  | NL      | EU        |      |
      | unknown IP address | none |         |           | 5    |

    @http
    Examples: HTTP
      | transport |
      | HTTP      |

    @grpc
    Examples: gRPC
      | transport |
      | gRPC      |

  Scenario Outline: Report per-entry lookup diagnostics with <transport>
    When I lookup locations with <transport>:
      | lookup             | kind | ip        | latitude | longitude |
      | unknown IP address | none | 192.0.2.1 |          |           |
      | invalid point      | none | 154.6     | 91       | 10        |
    Then I should receive batch diagnostics with <transport>:
      | lookup             | diagnostic             | code          |
      | unknown IP address | location-ip-error      | not_found     |
      | invalid point      | location-ip-error      | invalid_ip    |
      | invalid point      | location-lat-lng-error | invalid_point |

    @http
    Examples: HTTP
      | transport |
      | HTTP      |

    @grpc
    Examples: gRPC
      | transport |
      | gRPC      |

  Scenario Outline: Report per-entry diagnostics for transport metadata with <transport>
    When I lookup a location using metadata with <transport>:
      | lookup      | metadata lookup |
      | ip          | 192.0.2.1       |
      | geolocation | geo:test,180    |
    Then I should receive batch diagnostics with <transport>:
      | lookup          | diagnostic           | code            |
      | metadata lookup | location-ip-error    | not_found       |
      | metadata lookup | location-point-error | invalid_geo_uri |

    @http
    Examples: HTTP
      | transport |
      | HTTP      |

    @grpc
    Examples: gRPC
      | transport |
      | gRPC      |

  Scenario Outline: Reject an oversized batch with <transport>
    When I lookup 101 locations with <transport>
    Then I should receive <error> response with <transport>

    @http
    Examples: HTTP
      | transport | error         |
      | HTTP      | a bad request |

    @grpc
    Examples: gRPC
      | transport | error               |
      | gRPC      | an invalid argument |

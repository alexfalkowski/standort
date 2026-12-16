@get-location
Feature: Get a v2 location

  Scenario Outline: Get a location by a valid IP address with <transport>
    When I request a location with <transport>:
      | ip     | <ip>     |
      | method | <method> |
    Then I should receive a valid locations with <transport>:
      | kind      | <kind>      |
      | country   | <country>   |
      | continent | <continent> |

    @http
    Examples: HTTP
      | transport | method  | kind | ip             | country | continent |
      | HTTP      | params  | ip   | 95.91.246.242  | DE      | EU        |
      | HTTP      | params  | ip   | 45.128.199.236 | NL      | EU        |
      | HTTP      | params  | ip   | 154.6.22.65    | US      | NA        |
      | HTTP      | params  | ip   | 1.40.0.0       | AU      | OC        |
      | HTTP      | headers | ip   | 95.91.246.242  | DE      | EU        |
      | HTTP      | headers | ip   | 45.128.199.236 | NL      | EU        |
      | HTTP      | headers | ip   | 154.6.22.65    | US      | NA        |
      | HTTP      | headers | ip   | 1.40.0.0       | AU      | OC        |

    @grpc
    Examples: gRPC
      | transport | method   | kind | ip                                      | country | continent |
      | gRPC      | params   | ip   | 95.91.246.242                           | DE      | EU        |
      | gRPC      | params   | ip   | 45.128.199.236                          | NL      | EU        |
      | gRPC      | params   | ip   | 154.6.22.65                             | US      | NA        |
      | gRPC      | params   | ip   | 1.40.0.0                                | AU      | OC        |
      | gRPC      | params   | ip   | 2a02:8109:9f2e:4600:861e:b845:8bd4:b047 | DE      | EU        |
      | gRPC      | metadata | ip   | 95.91.246.242                           | DE      | EU        |
      | gRPC      | metadata | ip   | 45.128.199.236                          | NL      | EU        |
      | gRPC      | metadata | ip   | 154.6.22.65                             | US      | NA        |

  Scenario Outline: Report an invalid or unknown IP address with <transport>
    When I request a location with <transport>:
      | ip     | <ip>     |
      | method | <method> |
    Then I should receive a not found response with <transport>:
      | diagnostic | <diagnostic> |
      | code       | <code>       |

    @http
    Examples: HTTP
      | transport | method  | ip           | diagnostic        | code       |
      | HTTP      | params  | 0.0.0.0      | location-ip-error | not_found  |
      | HTTP      | params  | test         | location-ip-error | invalid_ip |
      | HTTP      | params  | <test>       | location-ip-error | invalid_ip |
      | HTTP      | params  | 154.6        | location-ip-error | invalid_ip |
      | HTTP      | params  | 2001:db8::zz | location-ip-error | invalid_ip |
      | HTTP      | params  | 192.0.2.1    | location-ip-error | not_found  |
      | HTTP      | headers | 0.0.0.0      | location-ip-error | not_found  |
      | HTTP      | headers | test         | location-ip-error | invalid_ip |
      | HTTP      | headers | <test>       | location-ip-error | invalid_ip |
      | HTTP      | headers | 154.6        | location-ip-error | invalid_ip |
      | HTTP      | headers | 2001:db8::zz | location-ip-error | invalid_ip |
      | HTTP      | headers | 192.0.2.1    | location-ip-error | not_found  |

    @grpc
    Examples: gRPC
      | transport | method   | ip           | diagnostic        | code       |
      | gRPC      | params   | 0.0.0.0      | location-ip-error | not_found  |
      | gRPC      | params   | test         | location-ip-error | invalid_ip |
      | gRPC      | params   | <test>       | location-ip-error | invalid_ip |
      | gRPC      | params   | 154.6        | location-ip-error | invalid_ip |
      | gRPC      | params   | 2001:db8::zz | location-ip-error | invalid_ip |
      | gRPC      | params   | 192.0.2.1    | location-ip-error | not_found  |
      | gRPC      | metadata | 0.0.0.0      | location-ip-error | not_found  |
      | gRPC      | metadata | test         | location-ip-error | invalid_ip |
      | gRPC      | metadata | <test>       | location-ip-error | invalid_ip |
      | gRPC      | metadata | 154.6        | location-ip-error | invalid_ip |
      | gRPC      | metadata | 2001:db8::zz | location-ip-error | invalid_ip |
      | gRPC      | metadata | 192.0.2.1    | location-ip-error | not_found  |

  Scenario Outline: Get a location by valid coordinates with <transport>
    When I request a location with <transport>:
      | latitude  | <latitude>  |
      | longitude | <longitude> |
      | method    | <method>    |
    Then I should receive a valid locations with <transport>:
      | kind      | <kind>      |
      | country   | <country>   |
      | continent | <continent> |

    @http
    Examples: HTTP
      | transport | method  | kind | latitude  | longitude  | country | continent |
      | HTTP      | params  | geo  | 52.520008 | 13.404954  | DE      | EU        |
      | HTTP      | params  | geo  | 52.377956 | 4.897070   | NL      | EU        |
      | HTTP      | params  | geo  | 43.000000 | -75.000000 | US      | NA        |
      | HTTP      | headers | geo  | 52.520008 | 13.404954  | DE      | EU        |
      | HTTP      | headers | geo  | 52.377956 | 4.897070   | NL      | EU        |
      | HTTP      | headers | geo  | 43.000000 | -75.000000 | US      | NA        |

    @grpc
    Examples: gRPC
      | transport | method   | kind | latitude  | longitude  | country | continent |
      | gRPC      | params   | geo  | 52.520008 | 13.404954  | DE      | EU        |
      | gRPC      | params   | geo  | 52.377956 | 4.897070   | NL      | EU        |
      | gRPC      | params   | geo  | 43.000000 | -75.000000 | US      | NA        |
      | gRPC      | metadata | geo  | 52.520008 | 13.404954  | DE      | EU        |
      | gRPC      | metadata | geo  | 52.377956 | 4.897070   | NL      | EU        |
      | gRPC      | metadata | geo  | 43.000000 | -75.000000 | US      | NA        |

  Scenario Outline: Get a location by IP address and coordinates with <transport>
    When I request a location with <transport>:
      | ip        | <ip>        |
      | latitude  | <latitude>  |
      | longitude | <longitude> |
      | method    | <method>    |
    Then I should receive valid locations with <transport>:
      | kind | country       | continent       |
      | ip   | <ip_country>  | <ip_continent>  |
      | geo  | <geo_country> | <geo_continent> |

    @http
    Examples: HTTP
      | transport | method | ip            | latitude  | longitude | ip_country | ip_continent | geo_country | geo_continent |
      | HTTP      | params | 95.91.246.242 | 52.377956 | 4.897070  | DE         | EU           | NL          | EU            |

    @grpc
    Examples: gRPC
      | transport | method | ip            | latitude  | longitude | ip_country | ip_continent | geo_country | geo_continent |
      | gRPC      | params | 95.91.246.242 | 52.377956 | 4.897070  | DE         | EU           | NL          | EU            |

  Scenario Outline: Get a partial location when one input is invalid or unmatched with <transport>
    When I request a location with <transport>:
      | ip        | <ip>        |
      | latitude  | <latitude>  |
      | longitude | <longitude> |
      | method    | <method>    |
    Then I should receive a partial location with <transport>:
      | kind      | <kind>      |
      | country   | <country>   |
      | continent | <continent> |

    @http
    Examples: HTTP
      | transport | method  | kind | ip            | latitude  | longitude | country | continent |
      | HTTP      | params  | geo  | 0.0.0.0       | 52.377956 | 4.897070  | NL      | EU        |
      | HTTP      | params  | geo  | test          | 52.377956 | 4.897070  | NL      | EU        |
      | HTTP      | params  | ip   | 95.91.246.242 | 91        | 10        | DE      | EU        |
      | HTTP      | headers | geo  | test          | 52.377956 | 4.897070  | NL      | EU        |
      | HTTP      | headers | ip   | 95.91.246.242 | test      | 180       | DE      | EU        |

    @grpc
    Examples: gRPC
      | transport | method   | kind | ip            | latitude  | longitude | country | continent |
      | gRPC      | params   | geo  | 0.0.0.0       | 52.377956 | 4.897070  | NL      | EU        |
      | gRPC      | params   | geo  | test          | 52.377956 | 4.897070  | NL      | EU        |
      | gRPC      | params   | ip   | 95.91.246.242 | 91        | 10        | DE      | EU        |
      | gRPC      | metadata | geo  | test          | 52.377956 | 4.897070  | NL      | EU        |
      | gRPC      | metadata | ip   | 95.91.246.242 | test      | 180       | DE      | EU        |

  Scenario Outline: Report invalid coordinates with <transport>
    When I request a location with <transport>:
      | latitude  | <latitude>  |
      | longitude | <longitude> |
      | method    | <method>    |
    Then I should receive a not found response with <transport>:
      | diagnostic | <diagnostic> |
      | code       | <code>       |

    @http
    Examples: HTTP
      | transport | method  | latitude | longitude | diagnostic             | code            |
      | HTTP      | params  | 91       | 10        | location-lat-lng-error | invalid_point   |
      | HTTP      | params  | 10       | 181       | location-lat-lng-error | invalid_point   |
      | HTTP      | headers | 91       | 10        | location-lat-lng-error | invalid_point   |
      | HTTP      | headers | 10       | 181       | location-lat-lng-error | invalid_point   |
      | HTTP      | headers | test     | 180       | location-point-error   | invalid_geo_uri |
      | HTTP      | headers | 90       | test      | location-point-error   | invalid_geo_uri |

    @grpc
    Examples: gRPC
      | transport | method   | latitude | longitude | diagnostic             | code            |
      | gRPC      | params   | 91       | 10        | location-lat-lng-error | invalid_point   |
      | gRPC      | params   | 10       | 181       | location-lat-lng-error | invalid_point   |
      | gRPC      | params   | nan      | 10        | location-lat-lng-error | invalid_point   |
      | gRPC      | params   | 10       | inf       | location-lat-lng-error | invalid_point   |
      | gRPC      | metadata | 91       | 10        | location-lat-lng-error | invalid_point   |
      | gRPC      | metadata | 10       | 181       | location-lat-lng-error | invalid_point   |
      | gRPC      | metadata | test     | 180       | location-point-error   | invalid_geo_uri |
      | gRPC      | metadata | 90       | test      | location-point-error   | invalid_geo_uri |

  Scenario Outline: Report coordinates with no matching location with <transport>
    When I request a location with <transport>:
      | latitude  | <latitude>  |
      | longitude | <longitude> |
      | method    | <method>    |
    Then I should receive a not found response with <transport>:
      | diagnostic | <diagnostic> |
      | code       | <code>       |

    @http
    Examples: HTTP
      | transport | method  | latitude   | longitude | diagnostic             | code      |
      | HTTP      | params  | 90         | 180       | location-lat-lng-error | not_found |
      | HTTP      | headers | 90         | 180       | location-lat-lng-error | not_found |
      | HTTP      | params  | -49.303721 | 69.122136 | location-lat-lng-error | not_found |
      | HTTP      | headers | -49.303721 | 69.122136 | location-lat-lng-error | not_found |

    @grpc
    Examples: gRPC
      | transport | method   | latitude   | longitude | diagnostic             | code      |
      | gRPC      | params   | 90         | 180       | location-lat-lng-error | not_found |
      | gRPC      | metadata | 90         | 180       | location-lat-lng-error | not_found |
      | gRPC      | params   | -49.303721 | 69.122136 | location-lat-lng-error | not_found |
      | gRPC      | metadata | -49.303721 | 69.122136 | location-lat-lng-error | not_found |

Feature: Service health and metrics

  @http
  Scenario: Health with HTTP
    When the system requests the "health" with HTTP
    Then the system should respond with a healthy status with HTTP

  @http
  Scenario: Liveness with HTTP
    When the system requests the "liveness" with HTTP
    Then the system should respond with a healthy status with HTTP

  @http
  Scenario: Readiness with HTTP
    When the system requests the "readiness" with HTTP
    Then the system should respond with a healthy status with HTTP

  @http
  Scenario: Metrics
    When the system requests the "metrics" with HTTP
    Then the system should respond with metrics

  @grpc
  Scenario Outline: Health with gRPC
    When the system requests the "<service>" health status with gRPC
    Then the system should respond with a healthy status with gRPC

    Examples:
      | service             |
      | standort.v1.Service |
      | standort.v2.Service |

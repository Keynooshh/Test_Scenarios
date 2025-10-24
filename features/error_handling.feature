Feature: Error Handling and Edge Cases
  In order to provide a robust API
  As a system
  I want to handle errors gracefully and provide meaningful responses

  Background:
    Given the secret key "test-secret" is set up

  Scenario: Server encryption error during registration
    When the server encounters an encryption error during registration
    Then I should receive an error message "Encryption error"
    And the response status should be 500

  Scenario: Token generation failure during login
    When the server encounters a token generation error during login
    Then I should receive an error message "Token generation failed"
    And the response status should be 500

  Scenario: Invalid token claims
    When I try to access protected resources with invalid token claims
    Then I should receive an error message "Invalid token claims"
    And the response status should be 401

  Scenario: Malformed JSON in request body
    When I send malformed JSON to any endpoint
    Then I should receive an error message "Invalid request"
    And the response status should be 400

  Scenario: Empty request body
    When I send an empty request body to any endpoint
    Then I should receive an error message "Invalid request"
    And the response status should be 400

  Scenario: Unsupported HTTP methods
    When I send a PATCH request to any endpoint
    Then I should receive a 404 error
    And the response should indicate method not allowed

  Scenario: Non-existent endpoints
    When I send a request to a non-existent endpoint
    Then I should receive a 404 error
    And the response should indicate endpoint not found

  Scenario: Large request payload
    When I send a request with an extremely large payload
    Then the server should handle it gracefully
    And either process the request or return an appropriate error

  Scenario: Special characters in todo titles
    Given a user named "alice" with password "password123" is registered
    And user "alice" logs in with password "password123" successfully
    When I create a todo with title "Task with special chars: !@#$%^&*()"
    Then I should receive the created todo with the special characters preserved
    And the response status should be 201

  Scenario: Very long todo title
    Given a user named "alice" with password "password123" is registered
    And user "alice" logs in with password "password123" successfully
    When I create a todo with a very long title
    Then the server should handle it appropriately
    And either create the todo or return a validation error

  Scenario: Unicode characters in usernames and passwords
    When I register with username "用户" and password "密码123"
    Then I should receive a success message
    And the response status should be 201

  Scenario: Network timeout simulation
    When the server takes too long to respond
    Then the client should handle the timeout gracefully
    And either retry or show an appropriate error message

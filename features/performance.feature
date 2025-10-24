Feature: Performance and Load Testing
  In order to ensure the API performs well under load
  As a system administrator
  I want to verify the API can handle multiple concurrent users

  Background:
    Given the secret key "test-secret" is set up
    And multiple users are registered with different credentials

  Scenario: Multiple users creating todos simultaneously
    Given users "alice", "bob", and "charlie" are registered and logged in
    When all three users create todos simultaneously
    Then all todos should be created successfully
    And each user should only see their own todos
    And the response times should be acceptable

  Scenario: High volume todo creation
    Given a user named "alice" with password "password123" is registered
    And user "alice" logs in with password "password123" successfully
    When user "alice" creates 100 todos rapidly
    Then all todos should be created successfully
    And user "alice" should see all 100 todos in their list
    And the server should maintain good performance

  Scenario: Concurrent updates to different todos
    Given user "alice" has created multiple todos
    When multiple update requests are sent to different todos simultaneously
    Then all updates should be processed successfully
    And each todo should reflect its intended changes
    And no data corruption should occur

  Scenario: Mixed operations under load
    Given multiple users are logged in and have created todos
    When users perform mixed operations (create, read, update, delete) simultaneously
    Then all operations should complete successfully
    And data integrity should be maintained
    And response times should remain acceptable

  Scenario: Memory usage under load
    Given the system is under heavy load
    When monitoring memory usage
    Then memory usage should remain stable
    And no memory leaks should be detected
    And garbage collection should work effectively

  Scenario: Response time consistency
    Given the system is handling multiple concurrent requests
    When measuring response times across different operations
    Then response times should be consistent
    And no significant performance degradation should occur
    And the 95th percentile response time should be acceptable

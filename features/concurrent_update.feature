Feature: Race Conditions and Concurrent Updates
  In order to demonstrate race condition vulnerabilities
  As a software developer
  I want to show that concurrent updates to the same todo can lead to data loss and unpredictable results

  Background:
    Given the secret key "test-secret" is set up
    And a user named "Alice" with password "pass" is registered
    And user "Alice" logs in with password "pass" successfully
    And a new task titled "Concurrent Task" is created

  Scenario: Two People Edit the Same Task at the Same Time
    When the first person tries to change the task's title to "A" many times
    And the second person tries to change the task's title to "B" many times
    Then both people should receive confirmation that their changes were saved
    And the final title of the task will be a random mix of the two versions

  Scenario: Concurrent title and completion updates
    Given a todo with title "Original Task" exists
    When one process updates the title to "New Title"
    And another process updates the completion status to true
    And both updates happen simultaneously
    Then the final state may be unpredictable
    And data loss may occur
    And the todo may end up in an inconsistent state

  Scenario: Multiple rapid updates to same field
    Given a todo with title "Original Task" exists
    When multiple processes rapidly update the title field
    And each process sends different title values
    Then the final title value is unpredictable
    And some updates may be lost
    And the system may show inconsistent data

  Scenario: Concurrent delete and update operations
    Given a todo with title "Task to Delete" exists
    When one process tries to delete the todo
    And another process tries to update the todo
    And both operations happen simultaneously
    Then the result is unpredictable
    And the system may behave inconsistently
    And error handling may be inadequate
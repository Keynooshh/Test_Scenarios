Feature: Todo Management
  In order to manage my tasks
  As an authenticated user
  I want to be able to create, read, update, and delete todos

  Background:
    Given the secret key "test-secret" is set up
    And a user named "alice" with password "password123" is registered
    And user "alice" logs in with password "password123" successfully

  Scenario: Create a new todo
    When I create a todo with title "Buy groceries"
    Then I should receive the created todo with an ID
    And the response status should be 201
    And the todo should have title "Buy groceries"
    And the todo should not be completed
    And the todo should have a creation timestamp

  Scenario: Create todo with empty title
    When I create a todo with title ""
    Then I should receive an error message "Invalid request"
    And the response status should be 400

  Scenario: Create todo with invalid JSON
    When I send invalid JSON to create a todo
    Then I should receive an error message "Invalid request"
    And the response status should be 400

  Scenario: Create todo without authentication
    When I create a todo with title "Buy groceries" without authentication
    Then I should receive an error message "Authorization header required"
    And the response status should be 401

  Scenario: Get all todos for new user
    When I get all todos
    Then I should receive an empty list
    And the response status should be 200

  Scenario: Get all todos after creating some
    Given I have created a todo with title "Task 1"
    And I have created a todo with title "Task 2"
    When I get all todos
    Then I should receive a list with 2 todos
    And the response status should be 200
    And the list should contain a todo with title "Task 1"
    And the list should contain a todo with title "Task 2"

  Scenario: Get all todos without authentication
    When I get all todos without authentication
    Then I should receive an error message "Authorization header required"
    And the response status should be 401

  Scenario: Get specific todo
    Given I have created a todo with title "Specific Task"
    When I get the todo by its ID
    Then I should receive the todo with title "Specific Task"
    And the response status should be 200

  Scenario: Get non-existent todo
    When I get a todo with ID "non-existent-id"
    Then I should receive an error message "Todo not found"
    And the response status should be 404

  Scenario: Get specific todo without authentication
    When I get a todo by ID without authentication
    Then I should receive an error message "Authorization header required"
    And the response status should be 401

  Scenario: Update todo title
    Given I have created a todo with title "Original Title"
    When I update the todo title to "Updated Title"
    Then I should receive the updated todo with title "Updated Title"
    And the response status should be 200

  Scenario: Update todo completion status
    Given I have created a todo with title "Task to Complete"
    When I update the todo completion status to true
    Then I should receive the updated todo with completed status true
    And the response status should be 200

  Scenario: Update both title and completion status
    Given I have created a todo with title "Original Task"
    When I update the todo title to "Updated Task" and completion to true
    Then I should receive the updated todo with title "Updated Task" and completed true
    And the response status should be 200

  Scenario: Update non-existent todo
    When I update a todo with ID "non-existent-id"
    Then I should receive an error message "Todo not found"
    And the response status should be 404

  Scenario: Update todo with invalid JSON
    When I send invalid JSON to update a todo
    Then I should receive an error message "Invalid request"
    And the response status should be 400

  Scenario: Update todo without authentication
    When I update a todo without authentication
    Then I should receive an error message "Authorization header required"
    And the response status should be 401

  Scenario: Delete existing todo
    Given I have created a todo with title "Task to Delete"
    When I delete the todo
    Then I should receive a success message "Todo deleted"
    And the response status should be 200
    And the todo should no longer exist in my todo list

  Scenario: Delete non-existent todo
    When I delete a todo with ID "non-existent-id"
    Then I should receive an error message "Todo not found"
    And the response status should be 404

  Scenario: Delete todo without authentication
    When I delete a todo without authentication
    Then I should receive an error message "Authorization header required"
    And the response status should be 401

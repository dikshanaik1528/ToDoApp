// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract TodoApp {
    // Each task structure
    struct Task {
        uint id;
        string content;
        bool completed;
    }

    // Mapping from user address to their tasks
    mapping(address => Task[]) private tasks;

    // Events
    event TaskCreated(address indexed user, uint taskId, string content);
    event TaskToggled(address indexed user, uint taskId, bool completed);
    event TaskDeleted(address indexed user, uint taskId);

    // Add a new task
    function createTask(string memory _content) public {
        uint taskId = tasks[msg.sender].length;
        tasks[msg.sender].push(Task(taskId, _content, false));
        emit TaskCreated(msg.sender, taskId, _content);
    }

    // Toggle task completion
    function toggleTask(uint _taskId) public {
        require(_taskId < tasks[msg.sender].length, "Task does not exist");
        tasks[msg.sender][_taskId].completed = !tasks[msg.sender][_taskId].completed;
        emit TaskToggled(msg.sender, _taskId, tasks[msg.sender][_taskId].completed);
    }

    // Delete a task (marks as empty string & false completed)
    function deleteTask(uint _taskId) public {
        require(_taskId < tasks[msg.sender].length, "Task does not exist");
        delete tasks[msg.sender][_taskId];
        emit TaskDeleted(msg.sender, _taskId);
    }

    // Get all tasks for the caller
    function getMyTasks() public view returns (Task[] memory) {
        return tasks[msg.sender];
    }
}

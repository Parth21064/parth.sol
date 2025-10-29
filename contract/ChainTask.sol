// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract VerifiableTaskList {

    enum Status { Pending, Completed }

    struct Task {
        uint256 id;
        string description;
        Status status;
    }

    Task[] public tasks;
    uint256 public taskCount;

    event TaskCreated(uint256 indexed id, string description);
    event TaskStatusUpdated(uint256 indexed id, Status status);

    function createTask(string memory _description) public {
        tasks.push(Task({
            id: taskCount,
            description: _description,
            status: Status.Pending
        }));
        emit TaskCreated(taskCount, _description);
        taskCount++;
    }

    function markCompleted(uint256 _taskId) public {
        require(_taskId < taskCount, "Task does not exist");
        tasks[_taskId].status = Status.Completed;
        emit TaskStatusUpdated(_taskId, Status.Completed);
    }

    function markPending(uint256 _taskId) public {
        require(_taskId < taskCount, "Task does not exist");
        tasks[_taskId].status = Status.Pending;
        emit TaskStatusUpdated(_taskId, Status.Pending);
    }

    function getTask(uint256 _taskId) public view returns (string memory, Status) {
        require(_taskId < taskCount, "Task does not exist");
        Task memory task = tasks[_taskId];
        return (task.description, task.status);
    }
}


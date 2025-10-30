# parth.sol
Verifiable Task List Smart Contract
Project Description
A web3-powered smart contract to manage verifiable task tracking on the blockchain! This project brings transparency, immutability, and trust to classic to-do lists. Perfect for learners and those looking to explore decentralized application (dApp) concepts.

<img width="960" height="540" alt="image" src="https://github.com/user-attachments/assets/24125c37-0083-4175-8a47-5a25309c96b4" />


What it does
Allows anyone to create tasks, mark them as pending or completed, and view the status at any time.

All actions are recorded on-chain, making the entire list publicly verifiable and tamper-proof.

You can interact with the deployed contract on the Celo Sepolia testnet using any compatible Ethereum wallet.

Features
Simple Task Creation: Add as many tasks as you want—each gets a unique ID.

Status Updates: Easily set tasks to "Pending" or "Completed" (and update as needed).

Transparency: All task events are logged on-chain for verifiability.

Beginner-Friendly: Clean code and clear documentation for those new to Solidity.

Live Demo!: See it in action on the Celo Sepolia testnet.

Deployed Smart Contract
View on Blockscout

Contract address: 0x6C08340EdAf22F797E471aaC2c36B114697b519b

Smart Contract Code
text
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

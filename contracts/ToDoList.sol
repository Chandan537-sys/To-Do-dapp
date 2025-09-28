// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract TodoList {
  struct Task {
    uint id;
    string content;
    bool completed;
  }

  mapping(uint => Task) public tasks;
  uint public taskCount;

  event TaskCreated(uint id, string content, bool completed);
  event TaskCompleted(uint id, bool completed);

  constructor() {
    createTask("Learn Solidity");
  }

  function createTask(string memory _content) public {
    taskCount++;
    tasks[taskCount] = Task(taskCount, _content, false);
    emit TaskCreated(taskCount, _content, false);
  }

  function toggleCompleted(uint _taskId) public {
    Task storage task = tasks[_taskId];
    task.completed = !task.completed;
    emit TaskCompleted(_taskId, task.completed);
  }
}
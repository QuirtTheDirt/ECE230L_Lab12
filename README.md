# Number Theory: Addition

In this lab, you’ve learned about One Hot and Binary state machines and how to build them.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Name
Triston Sinclair, Gabriel Jones, Isaac Larsen
## Summary
In this lab, we designed and implemented a one-hot finite state machine and a binary finite state machine for the same input map.

## Lab Questions

### Compare and contrast One Hot and Binary encodings
In one-hot encoding, the FSM uses one flipflop per state, while in binary encoding, the FSM instead needs only enough flipflops so that 2^n where n is the number of flipflops is greater than the number of states. In binary encoding, the whole system of flipflop outputs is treated as one binary output, with each unique number representing a state.

### Which method did your team find easier, and why?
One-hot was much more intuitive for us, as it follows directly from the map we drew. It is very simple to create a one-hot FSM from a map.

### In what conditions would you have to use one over the other? Think about resource utilization on the FPGA.
The Binary FSM uses fewer flipflops, so it is more resource efficient, though it is less intuitive to build it. However, it also has unused / invalid states in many implementations.

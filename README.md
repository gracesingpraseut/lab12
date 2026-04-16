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
Ange Nduwimana and Grace Singpraseuth

## Summary
In this lab we built a finite state machine using One Hot and Binary encodings. We learned how the states are stored using flip flops and how inputs control the path. This lab helped us see how each encoding could be useful in different situations.

## Lab Questions

### Compare and contrast One Hot and Binary encodings
One Hot uses one flip flop per state which means its simpler but it uses more hardware. Binary uses less flip flops but the logic is more complex.

### Which method did your team find easier, and why?
One Hot was easier because you can easily see each state on the board represented by their individual leds. Binary was a little more difficult because you had to read the binary code for the states.

### In what conditions would you have to use one over the other? Think about resource utilization on the FPGA.
One hot is useful when you need it to be simple but efficient, but you also have to make sure there are enough resources available. Binary is useful when trying to save resources. For example, if there are a lot of states, it may be more useful to use binary encoding since it uses less resources.

# CMPSC 122: Intermediate Programming
*Spring 2024*

The second C++ course, focused on classes, dynamic memory, linked lists, stacks, queues, templates, recursion, binary trees and algorithm analysis.

| Project | What Mohammad built | Tools |
|---|---|---|
| Project 12: Algorithm analysis | A report that timed three maximum subsequence sum algorithms (brute force, divide and conquer, linear scan), charted the results and compared them with expected complexity. | Word, Excel |
| Project 11: Binary search tree | A BST keyed by student name that reads course records from a file, keeps a running average per student, and writes an in-order report. | C++ |
| Project 10: Recursion vs dynamic programming | Two timed versions of a lattice path counter: plain recursion and a dynamic programming table. | C++ |
| Project 9: Priority queue | A templated priority queue on a growable array with insert, remove highest and priority changes. | C++ templates |
| Project 6: Matrix class | A `myMatrix` class with heap storage, copy constructor, destructor, assignment operator and concatenation. | C++ |

## Figures

Measured run time against array size from Project 12, one chart per algorithm.

| Brute force | Divide and conquer | Linear scan |
|---|---|---|
| ![Brute force run time](figures/runtime-brute-force.png) | ![Divide and conquer run time](figures/runtime-divide-and-conquer.png) | ![Linear scan run time](figures/runtime-linear.png) |

**Results:** the dynamic programming path counter ran in 0.001 s where the recursive version took 2.79 s on a 16 by 16 grid.

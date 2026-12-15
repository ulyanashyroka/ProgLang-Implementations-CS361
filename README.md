
# Programming Language Implementations | CS361

A collection of programming language implementations developed as part of CS361 – Programming Languages at Pace University.

This repository explores functional and logic programming paradigms through lecture-based implementations, recursive algorithms, type systems, data structures, and language-specific computational models.

## Standard ML (SML)

Exploration of functional programming through:

- Function definitions, type inference, and polymorphism
- Recursive functions and list processing
- Pattern matching and higher-order functions
- Currying and partial application
- Recursive datatypes and type constructors
- Binary search tree lookup and traversal algorithms
- Arithmetic expression trees
- Exception handling

### Files

- [SML implementations](sml/sml.sml)
- [SML execution output](sml/sml_output.txt)

## Prolog

Exploration of logic and declarative programming through:

- Facts, rules, predicates, and query examples
- Logical inference and relational programming
- Unification and backtracking
- Arithmetic expressions and recursive predicates
- Fibonacci and factorial implementations
- List membership and concatenation
- Cut operator and control of backtracking
- Bubble sort implementation

### Files

- [Prolog implementations](prolog/slides_shyroka.pl)
- [Prolog unit tests](prolog/tests_shyroka.pl)

### Testing and Execution

The Prolog implementation includes 25 lecture-based unit tests
using the SWI-Prolog PlUnit testing framework.

To run the tests from the repository root:

```bash
cd prolog
swipl -q -s tests_shyroka.pl -g run_tests -t halt
```

To execute the tests and save the output:

```bash
swipl -s tests_shyroka.pl -g run_tests -t halt > prolog_output.txt 2>&1
```

## Repository Structure

    ProgLang-Implementations-CS361/
    ├── sml/
    │   ├── sml.sml
    │   └── sml_output.txt
    ├── prolog/
    │   ├── slides_shyroka.pl
    │   └── tests_shyroka.pl
    └── README.md

## Development Environment

- Standard ML: SOSML
- Prolog: SWI-Prolog / SWISH

## Academic Information

- Course: CS361 – Programming Languages
- Institution: Pace University
- Author: Ulyana Shyroka

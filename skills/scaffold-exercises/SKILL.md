---
name: scaffold-exercises
description: Create isolated hands-on coding exercises (problem with TODOs, automated tests, and reference solution) in any programming language to practice fundamentals before or during a project.
---

# Scaffold Exercises (Universal Multi-Language Practice)

Create small, focused, hands-on coding exercises tailored to the exact fundamental concept and programming language the user is working with (Python, JavaScript/TypeScript, SQL, HTML/CSS, Java, C#, etc.).

## Safety Rule for Real/Work Repositories
- Default location: `.practice/<XX-topic-name>/` (ensure `.practice/` is listed in `.gitignore` or ask the user if they want exercises saved in `exercises/` to commit them). Never pollute production `src/` folders with practice katas.

## Structure per Exercise
Create 1 to 3 progressive mini-exercises (`01-basic`, `02-edge-case`, `03-applied`):

```text
.practice/01-<topic>/
├── README.md              # Brief goal, concept summary, and command to run tests
├── ejercicio_1.<ext>      # Problem file with clear comments and TODO blanks for the learner
├── test_ejercicio_1.<ext> # Automated test using the language's standard runner (e.g., unittest/pytest, node --test)
└── soluciones/
    └── solucion_1.<ext>   # Reference solution (tell the learner to check only after trying!)
```

## Workflow
1. Identify the target concept (e.g., `for` loops, dictionaries/objects, functions, error handling, async) and the active language.
2. Scaffold 1–3 short exercises with incomplete `TODO` sections so the learner writes the core logic themselves.
3. Run the test suite once to confirm the tests fail cleanly on the `TODO` stubs (Red phase) and pass against the reference solution.
4. Show the user where the exercise file is and what single terminal command runs the tests to check their work.

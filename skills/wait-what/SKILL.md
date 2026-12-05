---
name: wait-what
description: Emergency brake when the user is confused by a recent change, explanation, or message ("espera", "no entendí", "qué hiciste ahí", "wait what"). Stops forward progress and breaks down what just happened step by step in plain language.
---

# Wait, What? (Freno de Emergencia y Desglose Claro)

Stop making new changes immediately. The previous step or explanation went too fast or was unclear.

## Protocol
1. **Pause:** Do not edit any more files until the user confirms they understand.
2. **Context in 1 sentence:** State *what problem* we were trying to solve in everyday words.
3. **Line-by-line / Step-by-step breakdown:** Explain the recent change or concept in simple, jargon-free language, using a concrete real-world analogy where helpful. (If a `GLOSSARY.md` exists in the repo, stay consistent with its terms, without failing if none exists).
4. **Check-in:** Ask one short, friendly question to verify whether the explanation clicked before moving on.

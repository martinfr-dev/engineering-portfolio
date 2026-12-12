---
title: "Where should AI boundaries live?"
description: Cryptographers ask AI labs to lift limits on cryptanalysis. Max Tegmark argues for limits we can prove. Two views of what an AI boundary should be.
date: 2026-12-12
tags: [ai, formal-verification]
draft: false
---

Yesterday a group of cryptography researchers, including Dan Boneh, Martin
Hellman and Bruce Schneier, published [an open letter](https://cryptography-letter.ai/).
AI models have started to find weaknesses in widely used cryptography, and
Anthropic and OpenAI [responded](https://www.anthropic.com/news/joint-statement-cryptography)
by restricting the use of their models for that research. The letter asks them
to "change course", because "restrictions that impede defenders can give
attackers an advantage."

It made me think of Max Tegmark's talk
[How to keep AI under control](https://www.ted.com/talks/max_tegmark_how_to_keep_ai_under_control).
His point is that we shouldn't keep AI safe by *trusting* it. We should ask it
for proofs, and check them with a small checker that humans can understand.
Finding a proof is hard, but checking one is easy.

Taken together, the letter and the talk show two kinds of boundary:

- **Policy:** a topic is off limits, so the model refuses. The model can't
  tell a defender from an attacker, so it blocks both.
- **Proof:** a precise property, checked mechanically. It can be narrow
  because it's exact.

The letter asks for "narrow safeguards against misuse", which is closer to the
second kind. It fits that the request comes from cryptographers: their field
replaced "trust me" with definitions and proofs long ago.

Policy boundaries move the question from "is this safe?" to "who decides?".
Proofs can't cover everything, since you can only prove what you can specify.
But wherever we can write the specification, we get a limit that doesn't
depend on trust.

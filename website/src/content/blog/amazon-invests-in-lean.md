---
title: "Amazon invests in Lean"
description: Amazon is backing the Lean Focused Research Organization, betting that proofs, not only tests, should be in every developer's reach.
date: 2026-12-14
tags: [formal-verification, ai]
draft: false
---

While I'm learning Lean, I came across
[Amazon is investing in the Lean Focused Research Organization](https://www.amazon.science/news/amazon-is-investing-in-the-lean-focused-research-organization),
by Byron Cook and Shawn Bice. The Lean FRO is the team that builds Lean, and
Amazon is now giving it "substantial, long-term financial support", which the
article calls "the single largest donation in the FRO's history."

A few ideas from the note:

- **Proof, not only testing.** Tests check the cases you thought of. A proof
  shows that the system cannot misbehave on *any* input. The stated goal is to
  make proof accessible to every developer.
- **Lean is already in production.** Amazon uses Lean-based verification in
  Bedrock AgentCore (safety of AI agents), SampCert (differential-privacy
  guarantees) and AWS Neuron (compilation for AI chips). Its scientists also
  pair language models with Lean to prove distributed protocols correct.
- **Fund it in the open.** Amazon is supporting an independent organization
  instead of building its own tool, so customers, auditors and regulators can
  check the proof tools themselves.
- **AI and Lean need each other.** Generating Lean proofs has become a way to
  train models that make fewer mistakes, and in the other direction,
  "coupling generative AI with Lean's mathematical rigor will help enable
  verified, trustworthy AI agents."

For me, the last point is the interesting one. Writing proofs used to take
specialists and a lot of time, which kept proof assistants out of most
engineering work. If AI writes the proofs and Lean checks them, that cost
drops, and a proof becomes something an ordinary team can ask for.

*This post was written with the help of AI.*

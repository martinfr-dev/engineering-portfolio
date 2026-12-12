# Engineering Portfolio — Martín Rouaux

Software engineer with 20+ years of experience and a research background in formal methods.
This repository collects projects across four areas I work in: **formal verification**,
**post-quantum security**, **blockchain** and **software engineering**. Each project lives
in its own folder with its own README, build instructions and tests.

[LinkedIn](https://linkedin.com/in/martinfrouaux) · La Plata, Argentina (remote)

---

## Areas of focus

### Formal verification
I started in program analysis: my published research covers static analysis of the memory
and resource usage of programs, including compositional heap analyses and resource usage
contracts for Java and .NET. I'm now coming back to the field through **Lean 4**, turning
informal arguments into machine-checked proofs.

### Post-quantum security
Quantum computers will break today's public-key cryptography (RSA, ECDSA, ECDH). The NIST
standards (ML-KEM / FIPS 203, ML-DSA / FIPS 204, SLH-DSA / FIPS 205) are the replacements.
I'm interested in how these schemes work, how to implement them correctly, and what moving
to them costs real systems, especially blockchains, which depend on signatures.

### Blockchain
I build Hedera Hashgraph features in production, I hold the Cyfrin Updraft Smart Contracts
Auditor certification, and I'm a Cardano Certified Associate. My focus is smart contract
security: finding bugs, writing invariants and testing them.

### Software engineering
Over two decades I've worked as a developer, tech lead and platform engineer across many
domains. One thread runs through all of it: automation that checks software is correct.
That means test frameworks, CI/CD pipelines and release automation that catch problems
before they reach production. Formal verification is the next step on that path.

---

## Projects

| Project | Area | What it shows | Status |
|---|---|---|---|
| [`lean-verified-algorithms`](./lean-verified-algorithms) | Formal verification | Classic algorithms with Lean 4 correctness proofs, starting with insertion sort. | In progress |
| [`website`](./website) | Software engineering | Personal site and blog built with Astro. Post front matter is checked against a schema, and CI checks, builds and deploys to GitHub Pages. | In progress |

---

## Research background

**INRIA, CAMUS Laboratory** — Research Intern, Strasbourg, France (2010).
Research on program memory consumption, through the INRIA International Internship program.

**Clarius Consulting, for Microsoft** — External Consultant (2010).
Reviewed test suites and technical documentation for Microsoft's Protocol Engineering Team.

**Publications**
- *Quantitative dynamic memory analysis for Java*
- *A compositional analysis of heap memory requirements*
- *On transforming Java-like programs into memory-predictable code*
- *Resource Usage Contracts for .NET*

---

## Skills

- **Formal methods:** static program analysis, resource and memory usage analysis, program contracts, formal verification
- **Proof assistants:** Lean 4
- **Cryptography:** post-quantum schemes (ML-KEM, ML-DSA), zero-knowledge proofs
- **Blockchain:** Hedera Hashgraph, Cardano, Solidity, smart contract auditing
- **Programming:** Python, Java, Solidity, Go
- **Engineering:** test automation, CI/CD, cloud infrastructure, technical leadership

## Education & certifications

- **University of Buenos Aires** — Licenciatura in Computer Science
- Smart Contracts Auditor — Cyfrin Updraft (2024)
- Cardano Blockchain Certified Associate — Cardano Academy (2024)
- Fundamentals of Zero-Knowledge Proofs

---

## Repository layout

Each project is self-contained:

```
<project>/
  README.md      problem, approach, results, how to run it
  src/ or lake   code or Lean sources
  tests/         tests, test vectors, CI checks
```

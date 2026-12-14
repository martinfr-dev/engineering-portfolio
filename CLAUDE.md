# CLAUDE.md

Public engineering portfolio of Martín Rouaux (GitHub: `martinfr-dev`). It is a monorepo of
self-contained projects across four areas: software engineering, formal verification,
post-quantum security and blockchain. The root [README.md](README.md) is the portfolio's front
page; read it for background.

## Projects

| Folder | What it is | Build / check |
|---|---|---|
| `lean-verified-algorithms/` | Classic algorithms with Lean 4 correctness proofs, Lean core only (no Mathlib). Library `VerifiedAlgorithms`. | `lake build` |
| `functional-programming-in-lean/` | Workbook for the book *Functional Programming in Lean*: one file per chapter in `FunctionalProgrammingInLean/`, imported from `FunctionalProgrammingInLean.lean`. | `lake build` |
| `website/` | Astro site and blog, deployed to GitHub Pages at https://martinfr-dev.github.io/engineering-portfolio/ | `npm run check && npm run build` (Node 24, see `.nvmrc`) |

Run commands from inside the project folder.

## Lean conventions

- Toolchain pinned in each project's `lean-toolchain` (currently `leanprover/lean4:v4.36.0`); keep both projects on the same version.
- `autoImplicit = false` in every lakefile.
- CI builds with `--wfail`, so warnings (including `sorry`) fail the build. Don't leave `sorry` or unused-variable warnings.
- Each module gets a `/-! ... -/` header saying what it is (and, for proofs, what correctness means); public defs and theorems get `/-- ... -/` docstrings.
- Code lives in a namespace matching the library and module, e.g. `VerifiedAlgorithms.InsertionSort`.
- New modules must be imported from the library root file (`VerifiedAlgorithms.lean`, `FunctionalProgrammingInLean.lean`) and, for `lean-verified-algorithms`, added to the README's module table.
- In the workbook, sections follow the book's chapter and section headings, each with a link to the book page; exercises go under `### Exercises`.

## Website conventions

- Blog posts are Markdown in `website/src/content/blog/`. Front matter is validated by `website/src/content.config.ts`; allowed tags are `formal-verification`, `post-quantum`, `blockchain`, `software-engineering`. `draft: true` posts are never published.
- The site is served under the `/engineering-portfolio/` base path; build internal links with `url()` from `src/paths.ts`, not hard-coded paths.

## CI

`.github/workflows/` has one workflow per project, triggered by path filters:
- `lean-verified-algorithms.yml` — `lake build --wfail`.
- `website.yml` — check and build on PRs; deploy to Pages only from `main`.

A new project that needs CI gets its own workflow file with matching path filters.

## Working rules

- **One project at a time.** Create a project folder, and its row in the root README's Projects table, only when work on it actually starts. No placeholder folders, empty modules or "planned" rows. Inside a project, add modules one at a time together with Martín, not ahead of him.
- Each project is self-contained with its own README (what it is, how to build it).
- Writing style for READMEs and posts: plain, direct English, short sentences, no marketing language.
- **Git identity:** commit as `martinfr-dev` <`187444666+martinfr-dev@users.noreply.github.com`> (set in the repo-local config). The global gitconfig still holds an old work identity; check `git config user.email` before committing.
- The `origin` remote is HTTPS without credentials; push over SSH (`git@github.com:martinfr-dev/engineering-portfolio.git`).
- Commit messages: short imperative subject (e.g. "Add lean-verified-algorithms with insertion sort").

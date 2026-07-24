# Contributing to KCF

Thanks for your interest — KCF is an open standard and it gets better with more
eyes on the grammars, the analyzer, and the emitters.

## Ground rules

- Be respectful; we follow the [Code of Conduct](CODE_OF_CONDUCT.md).
- By contributing you agree your work is licensed under [Apache-2.0](LICENSE).
- KCF is open-core. This repository is the **open standard** — grammars,
  compiler, analyzer, IR schema, foundational presets, and the LLM codegen pack.
  It **stops at the semantic IR**; deterministic emitters and the runtime are a
  separate commercial platform that composes it. See [OPEN_CORE.md](OPEN_CORE.md)
  — we will not merge changes that make the open standard depend on proprietary
  code.

## Development setup

```bash
git clone https://github.com/OWNER/kcf.git && cd kcf
python -m venv .venv && . .venv/bin/activate     # Windows: .venv\Scripts\activate
pip install -e .            # provides the `kcf` command + jsonschema
```

`kcf-oss/` and `semantic-core/` must stay **sibling directories** — the
toolchain resolves the shared semantic core by relative path.

## Changing or adding a grammar

Grammar changes are semantic commitments, not just code. Read
**[kcf-oss/docs/EXTENDING.md](kcf-oss/docs/EXTENDING.md)** for the full recipe
(what to touch, in what order, how to version it). For anything beyond a small
tweak — a new dimension, a breaking IR change, or a new grammar family — **open a
[Grammar RFC](https://github.com/OWNER/kcf/issues/new?template=grammar_rfc.md)
first** and reach agreement before implementing. Record every contract-affecting
change in [CHANGELOG.md](CHANGELOG.md).

## The one gate you must pass

Every change must keep the conformance gate green:

```bash
python semantic-core/tools/build_rules.py
python kcf-oss/tools/build_semantic_rules.py
kcf check                    # == python kcf-oss/tools/kcf.py check
```

CI runs exactly this on every pull request. If `kcf check` is green locally, CI
will be too.

## What each kind of change needs

- **Grammar edits** (`kcf-oss/grammars/**`): intentional versioning, whitespace
  normalization (`tools/normalize_stack.py --write`), lint (`tools/lint_stack.py`),
  lock regeneration, updated docs, and updated compatibility metadata. Module
  filenames, start productions, and dependencies are normative in
  `config/grammar-stack.json`.
- **Analyzer rules**: a rule ID must exist in the catalogue, and every automated
  handler needs a negative regression fixture under `tests/fixtures/invalid/`.
- **Emitters**: must produce a `trace-manifest.json` and report unsupported
  meaning rather than silently dropping it (decision D-005).
- **Do not hand-edit generated files** (semantic catalogues, coverage, fixture
  indexes, module locks, `*.golden.json`). Change the source and regenerate.

See `kcf-oss/AGENTS.md` and `.llm/MAINTENANCE.md` for the full maintainer rules.

## Pull request checklist

1. `kcf check` is green.
2. New behavior has a fixture/golden; new analyzer rules have negative fixtures.
3. Docs updated (README / QUICKSTART / docs) if user-facing.
4. One focused change per PR; describe the *why*, not just the *what*.

## Adding a code-generation stack

New tech-stack examples for the codegen pack are high-value and easy to
contribute: copy a folder under `kcf-oss/codegen/stacks/`, write a `stack.json`
(validated against `stack-target.schema.json`), and author an `EXAMPLE.md` that
realizes the reference `business-application` model in your stack — faithfully
honoring its lifecycle and the `UpdateCustomer` action contract. See
`kcf-oss/codegen/README.md`.

## Good first issues

Look for the [`good first issue`](https://github.com/OWNER/kcf/labels/good%20first%20issue)
label. Docs improvements, additional example `.kcf` domains, new code-generation
stacks, and new emitter targets are especially welcome.

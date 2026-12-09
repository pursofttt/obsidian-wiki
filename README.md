# Requirements ↔ Code Gap Wiki

A requirements-traceability knowledge base that an LLM agent (**Sunny**, via opencode)
builds and maintains for you. Upload a **requirement change / enhancement document** and
Sunny works out — with evidence — which of its requirements are already implemented in
the codebase, which are partial, missing, contradicted by current behavior, or too
ambiguous to verify.

Based on the [LLM Wiki pattern](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f),
applied to the gap between what documents *ask for* and what the code *does*. Instead of
re-deriving the requirement-to-code mapping on every change request (RAG), Sunny compiles
the traceability matrix once — requirements, business vocabulary, code modules,
interfaces, and verdicts — and keeps it current. Gap reports compound.

## The two sources of truth

| Layer | Folder | Contains | Sunny may |
|-------|--------|----------|-----------|
| Requirement docs | `raw/` | change/enhancement docs, specs, tickets | read only |
| Code snapshot | `code/` | the codebase under analysis | read only |
| The wiki | `wiki/` | requirements, modules, terms, gap reports | **write** |

## The pipeline

```
raw/         →  inbox/          →  (Sunny ingests)      →  processed/
requirement     converted .md       pages + gap report      archived .md
docs            (the queue)         + verdicts
                                                    code/ ──(MAP)──▶ module,
                                                                    interface, term pages
```

1. **Add the codebase** (once, and on refreshes) — put the code under `code/`, then
   `./tools/map-code.ps1`. Sunny indexes modules and interfaces and harvests the code
   vocabulary into `wiki/glossary.md`.
2. **Add sources** — drop requirement-change documents (PDF, DOCX, HTML, MD, images, …)
   into `raw/`.
3. **Convert** — `./tools/convert-all.ps1` stages them into `inbox/`.
4. **Ingest** — `./tools/ingest.ps1`. Sunny extracts atomic requirements, bridges the
   business wording to code wording, traces each requirement into `code/`, and writes a
   **gap report** with a verdict per requirement.
5. **Review** — read the gap report and graph in Obsidian.
6. **Archive** — `./tools/mark-all-processed.ps1` moves the queue into `processed/`.

`raw/` and `code/` are never modified.

### Install the `sunny` command (optional)

```powershell
./tools/install-alias.ps1
# then, from anywhere: sunny -Map | sunny -Ingest | sunny -Gaps | sunny -Status
```

## Structure

```
gap-wiki/
├── raw/          # immutable requirement docs; assets/ for images
├── code/         # codebase under analysis (read-only for Sunny)
├── inbox/        # converted markdown awaiting ingest (the queue)
├── processed/    # converted markdown already ingested (archive)
├── wiki/         # the LLM-maintained knowledge base
│   ├── entities/   # REQUIREMENTS (REQ-*), code MODULES, INTERFACES
│   ├── concepts/   # BUSINESS TERMS and RULES (request wording ↔ code wording)
│   ├── gaps/       # gap reports: one per requirement-change document
│   ├── sources/    # one summary page per ingested source
│   ├── synthesis/  # cross-cutting findings & filed-back answers
│   ├── glossary.md # business term ↔ code term mapping table
│   ├── index.md    # content catalog
│   ├── log.md      # chronological activity record
│   └── processed.md# audit table of ingested files
├── tools/        # PowerShell helpers
└── AGENTS.md     # the schema — how Sunny operates (map / ingest / gap-analyze / query / lint)
```

## The wording bridge

Requirement documents and code rarely speak the same language ("billing state" vs
`Invoice.status` vs `t_invoice.sts_cd`). Every business term gets a concept page with two
wording lists — **request wording** and **code wording** — and a row in
`wiki/glossary.md`. That table is what lets Sunny resolve a sentence in a document into
files and symbols in the codebase, and it is itself a gap detector: a request term with
no code wording is either a missing feature or a clarification question.

## Verdict vocabulary

Every requirement carries one: `implemented` · `partial` · `missing` · `conflict` ·
`ambiguous` · `unassessed`. Every verdict cites a verbatim document quote and a
`code/path:line` (or records the searches that found nothing).

## Operations

**Map** — `./tools/map-code.ps1`. Indexes `code/` into module/interface pages and the
glossary. Re-run after big code refreshes; stale evidence gets flagged.

**Ingest** — `./tools/ingest.ps1`. For requirement docs this also runs gap analysis
automatically.

**Gap-analyze** — `./tools/analyze-gaps.ps1 [-Source <doc>] [-All]`. (Re)runs the
document-vs-code comparison and updates the reports in `wiki/gaps/`.

**Query** — ask Sunny questions: "Which requirements touch BillingService?", "Where is
the settlement lock enforced?", "What did CR-2026-014 ask that we never built?" It
answers with `[[citations]]` and `path:line` evidence. Good answers get filed back as
synthesis pages.

**Lint** — `./tools/sunny.ps1 -Prompt "lint the wiki"`. Reports unassessed requirements,
stale `path:line` evidence, unmapped wording, orphan pages, contradictions, and code
that no requirement covers.

## Using with Obsidian

1. Open this folder as your Obsidian vault.
2. Graph View: requirements cluster around the modules and terms they touch.
3. Dataview (optional): pages carry YAML frontmatter (`kind`, `status`, `tags`).

## Tips

- Map the code **before** ingesting the first requirement doc, or verdicts stay `unassessed`.
- Review the first few gap reports closely and correct Sunny's term mappings — the
  glossary is leverage; everything downstream uses it.
- Refresh `code/` when the real repo moves, then re-run `-Map`; lint finds the stale evidence.
- The wiki is a git repo (`code/` is gitignored): you get version history of the
  traceability matrix for free.

Your job: curate documents and code, review gap reports, decide what to act on.
Sunny's job: extraction, tracing, evidence, bookkeeping.

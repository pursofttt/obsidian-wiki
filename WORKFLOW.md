# Requirements ↔ Code Gap Wiki — Workflow

From a codebase + a requirement-change document to an evidenced gap report, end to end.

Two inputs, one queue:

```
raw/     →  inbox/  →  (Sunny ingests + gap-analyzes, writes wiki/)  →  processed/
code/    →  (Sunny maps it once, reads it forever)                    →  wiki/gaps/
```

`raw/` holds requirement documents (never modified). `code/` holds the codebase under
analysis (also never modified — Sunny only reads it). `inbox/` is the queue of converted
markdown; `processed/` is the archive.

---

## Phase 0 — Map the code (once, and on refreshes)

Place the codebase under `code/` (e.g. `code/microblog/`), then:

```powershell
./tools/map-code.ps1                    # whole snapshot
./tools/map-code.ps1 -Scope "src/billing"
```

Sunny follows the **MAP** workflow in `AGENTS.md`: module pages, interface pages,
business-term pages harvested from the code vocabulary, and rows in
`wiki/glossary.md` — all backed by `code/path:line` citations. Later gap analyses reuse
this index instead of re-reading the world.

> `code/` is gitignored — refresh the snapshot yourself (re-clone/copy); the wiki's git
> history tracks the *analysis*, not the code.

---

## Phase 1 — Add and convert requirement documents

Drop the change/enhancement documents into `raw/` (PDF, DOCX, HTML, TXT, MD, images),
then:

```powershell
./tools/convert-all.ps1                 # or one file: ./tools/convert-to-md.ps1 cr-014.docx
```

Images are queued as-is; Sunny views them at ingest (mockups feed the `Interface` pages).

---

## Phase 2 — Ingest (this triggers gap analysis)

```powershell
./tools/ingest.ps1                      # or: ./tools/ingest.ps1 -File cr-014.md
```

For each queued item Sunny, per `AGENTS.md`:

1. writes a source page in `wiki/sources/`,
2. extracts **atomic requirements** as `REQ-*` pages (`status: unassessed`),
3. bridges wording — fills **Request wording** on business-term pages + `wiki/glossary.md`,
4. runs **GAP-ANALYZE**: resolves each requirement through the glossary, reads the actual
   code under `code/`, assigns a verdict (`implemented | partial | missing | conflict |
   ambiguous`), and writes `wiki/gaps/Gap Report - <doc>.md`,
5. updates index/log/glossary. If `code/` is empty, verdicts stay `unassessed`.

A requirement document typically touches 30–40 pages. Use `-DryRun` to see the prompt.

## Phase 3 — Review and archive

Read the gap report (summary table → per-requirement findings → undocumented code
behavior). Check the graph: requirements should cluster around modules and terms. When
happy:

```powershell
./tools/mark-all-processed.ps1          # archives queue, records in wiki/processed.md
```

## Phase 4 — Re-analyze, query, lint

```powershell
./tools/analyze-gaps.ps1 -Source "CR-2026-014"   # re-run one doc's analysis (code moved?)
./tools/analyze-gaps.ps1 -All                    # refresh everything
./tools/sunny.ps1 -Status                        # page counts + verdict tally + queue
./tools/sunny.ps1 -Prompt "which requirements touch app.auth?"
./tools/sunny.ps1 -Prompt "lint the wiki"
```

Lint special to this wiki: unassessed requirements, stale `path:line` evidence after a
code refresh, request terms with no code wording, code surfaces no requirement covers.

---

## Visual summary

```
PHASE 0: MAP            code/microblog/** ─ map-code.ps1 ─→ wiki/entities (modules,
                                                     interfaces) + concepts + glossary
PHASE 1: CONVERT        raw/cr-014.docx ─ convert-all.ps1 ─→ inbox/cr-014.md
PHASE 2: INGEST+GAPS    ingest.ps1 ─→ sunny run:
      sources/ + REQ-* pages + term bridging + code tracing
      ─→ wiki/gaps/Gap Report - <doc>.md (verdict per requirement)
PHASE 3: ARCHIVE        mark-all-processed.ps1 ─→ processed/ + wiki/processed.md
PHASE 4: KEEP CURRENT   refresh code/ ─→ -Map ─→ lint (stale evidence)
                        new doc ─→ repeat 1-3; cross-cutting findings ─→ synthesis/
```

## File states

| Location          | Purpose                                | Who writes        |
|-------------------|----------------------------------------|-------------------|
| `raw/`            | Requirement docs (immutable)           | Human             |
| `code/`           | Code snapshot (read-only for Sunny)    | Human             |
| `inbox/`          | Markdown + images awaiting ingest      | `convert-all.ps1` |
| `processed/`      | Items already ingested                 | archive step      |
| `wiki/entities/`  | Requirements, modules, interfaces      | Sunny             |
| `wiki/concepts/`  | Business terms and rules               | Sunny             |
| `wiki/gaps/`      | Gap reports (one per requirement doc)  | Sunny             |
| `wiki/synthesis/` | Cross-cutting findings                 | Sunny (when asked)|
| `wiki/glossary.md`| Term ↔ code wording map                | Sunny             |
| `wiki/index.md` / `log.md` / `processed.md` | Catalog / timeline / audit | Sunny / archive step |

## Tips

1. **Map before first ingest** — otherwise everything lands `unassessed`.
2. Correct Sunny's glossary rows early; the bridge is leverage for every future doc.
3. After a code refresh, `-Map` then lint — it hunts stale `path:line` evidence.
4. Keep `code/` shallow-cloned (`git clone --depth 1`) — snapshots are read, not versioned.
5. One document at a time early on; batch once the verdict style matches your taste.

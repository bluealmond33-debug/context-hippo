# RULES — How records are made

1. Dated file names: `YYYY-MM-DD-topic.md`.
2. Never discard PDF/PPT/Word/recording originals. They live in the destination folder's `_raw/`; the Markdown digest sits right next to them in the same folder.
3. The first line of a digest names its original: `> Origin: _raw/filename.pdf`.
4. Digests separate fact / interpretation / unverified. Extraction tools like MarkItDown are fine; AI never overwrites originals.
5. Meeting notes include attendees, discussion, decision candidates, and next actions (`99 Templates/meeting.md`).
6. Confirmed decisions split out into `02 Decisions/ADR-NNNN-title.md` (`99 Templates/adr.md`).
7. Large decks, recordings, and video go through Git LFS or a Drive link — plain Git on GitHub cannot exceed 100 MB per file (see `.gitattributes`).
8. Commit messages say what changed and where the original lives.

> What counts as "organized" — the four Inbox steps — is defined once, in `AGENTS.md` → "Inbox processing". Who may change which files is defined in [GOVERNANCE.md](GOVERNANCE.md).

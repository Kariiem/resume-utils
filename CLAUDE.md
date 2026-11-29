# resume-utils

Karim Taha's résumés, written in Typst. The `.typ` files are the source of truth for
both content and layout; the PDFs are committed build outputs.

## Files
- `resume-backend.typ`: backend / distributed systems résumé (primary target). Framed
  for general mid-to-senior backend roles and ATS matching; Elixir/OTP is presented as
  the production stack, not the headline. (Renamed from `resume.typ`.)
- `resume-system-programmer.typ`: systems programming résumé (C, compilers, QEMU).
- `resume-layout.typ`: shared page setup (`resume` show function) and the `section`,
  `entry`, `contact` helpers. Layout changes go here so both résumés stay identical.
  Header and education stay inline in each résumé because the test reader parses them.
- `resume-icon-in-use.typ` + `setup-icons.sh` + `icons.sha256`: the five Font Awesome
  SVGs, downloaded and SHA-256 verified into git-ignored `fontawesome/`.
- `tests/test_typst.py`: compiles each résumé and checks rendered content, links, page
  count, entry integrity, clipping and section order against the `.typ` source.
- `other/` (git-ignored): private family CVs; never commit or publish.
- Branch `tex-implementation`: the old Org/Emacs/Docker/XeLaTeX workflow (removed from
  `main` in 9a43b89). Not needed on `main`.

## Commands
```sh
./setup-icons.sh                              # once
typst compile resume-backend.typ              # -> resume-backend.pdf
typst compile resume-system-programmer.typ    # -> resume-system-programmer.pdf
python3 -m unittest discover -s tests -v      # needs typst, pdftotext, pdfinfo
```
Typst 0.15.1, bundled New Computer Modern font, no packages. After any content change,
recompile both PDFs, render them (`pdftoppm -png -r 80`) and look at the pages, then run
the tests. Commit the regenerated PDFs with the source.

## Structure and layout rules
- Section order (Yale College technical résumé template, adapted for 2+ years of work):
  SUMMARY → TECHNICAL SKILLS → EXPERIENCE → PROJECTS → EDUCATION (last, one entry).
- Target one page each (tests allow at most 2, but one is the goal). Fit by cutting
  weak content, never by changing fonts, sizes or spacing.
- Avoid bullets whose last line holds one or two words; reword to save the line.
- Summary 2–3 lines; skills at most 3 labeled lines (Languages / Tools / Skills).
- Keep formatting in `resume-layout.typ` unchanged unless the user asks.

## Typst / test gotchas
- `~` is a non-breaking space in Typst: write `\~` for a literal tilde (`\~45 ms`).
- Backtick `code` renders without backticks; prefer plain text in bullets.
- The test reader is regex-based (`source_expectations`): keep `#section("TITLE")[`,
  `#entry(` with quoted title/date, `organization: [...]`, `- ` bullets, `*Label:* value \`
  skill rows, and a plain-paragraph SUMMARY. `normalize()` drops hyphens/dashes, joins
  `/ ` line breaks and maps `\~`; extend it rather than weakening assertions.

## Content facts (confirmed by the user; do not contradict or overclaim)
- Location line: `Cairo, Egypt (UTC+2, EU-aligned) · Open to remote roles` (open to any
  time zone, EU preferred).
- sonnen GmbH (lowercase brand): home battery storage and virtual power plants (VPP).
  Backend Engineer, Elixir/OTP, CQRS/ES, August 2025 – present.
- GSoC 2023 (QEMU, bsd-user Armv7) and GSoC 2024 (Haskell.org, GHC parse error
  recovery) were paid; list them under EXPERIENCE as "(paid contract)" and count them in
  "2+ years of professional experience" (~26 months total as of 2026-11).
- GSoC 2024: the GHC error-recovery merge request was **never merged** (mentor had no
  time; the mentor's backtracking `catch` trick in Happy's LALR parser made parsing
  O(n²)). Never claim the recovery work was merged, and never
  credit Happy's `catch` mechanism to Karim (confirmed: he did not write it).
  His own Happy work: rewrote fixed-point/closure computations, and 3 merged PRs removing
  deprecated flags and dead code (non-Array target, non-GHC mode), splitting
  `happyDoActions`, 32-bit tables. Whether the closure rewrite was part of the merged PRs
  is unconfirmed, so don't call it merged.
- QEMU: 7 upstreamed commits. The project goal (Armv7 binaries on amd64) is phrased as
  "toward", not as finished.
- JavaScript/TypeScript were removed on purpose (only there for ATS keyword matching).
- Python stays in Languages (confirmed), even with no Python bullet.
- 2020 self-study (COVID stay-home): Terence Tao's Analysis I, every exercise solved
  (paper notebooks). Tao's book page lists Karim under "Contributors" ("Thanks to all
  those who have contributed corrections"); per-erratum credit isn't shown, so say
  "credited ... for corrections", nothing more specific. Lives as an entry under
  EDUCATION (not Research/Volunteer).
- Locust load testing was removed on purpose (the user doesn't want to showcase that
  Python work); don't bring it back.
- Frame the candidate as mid-level, not senior.
- The flaky-test / HiGHS MILP / big-M work is not wanted on the systems résumé (the user
  dislikes it); don't add it back there.
- No file counts ("(33 files)" etc.) in bullets: the user finds them amateurish.
- ccm (github.com/Kariiem/ccm, public, 2025): header-only C build system modeled on
  Zig's build system. In PROJECTS on both résumés (backend: 1 bullet; systems: 2).
  The -MMD header tracking in its README is future work, never claim it.
- Projects: backend = ccm + Lang; systems = ccm + Lang + VHDL processor (the user
  wants VHDL kept). Search engine and RSA were dropped.
- Never list the user's Elixir side projects (Raylixir, Todo-app-api,
  Erlang-OTP-simple-games: the user calls them trashy) or the Kotlin cable-* apps
  (cablemouse, cable-cam: written by Claude, the user only architected them).
- Confirmed for the backend résumé's skills (ATS keywords): Docker, Kubernetes, CI/CD,
  REST, microservices, Redis, Kafka, unit/integration testing. Not cloud providers:
  never list AWS/GCP/Azure.
- Add no new facts or numbers without the user confirming them.

## Review persona
The user asks for reviews as "Gauss, the hiring-prince": a hiring manager for
mid-to-senior Elixir roles (or systems roles for the second résumé). Optimize for being
shortlisted: strongest evidence first, outcome-first bullets, cut anything that dilutes
the signal (old student projects, editors in skills), honest claims that survive an
interview.

## Git
Remote `origin` = `git@github.com:Kariiem/resume-utils.git`. Commit only when asked;
work on a branch, then merge to `main` and push when the user asks.
Untracked local files to leave alone: `.project.el`, `Yale-College-Technical-Resume-Template.docx`.

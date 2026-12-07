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
  `entry` takes an optional `impact: [...]` (italic line under the organization, above the
  bullets; added 2026-12 at the user's request).
  Header and education stay inline in each résumé because the test reader parses them.
- `resume-icon-in-use.typ` + `setup-icons.sh` + `icons.sha256`: the five Font Awesome
  SVGs, downloaded and SHA-256 verified into git-ignored `fontawesome/`.
- `tests/test_typst.py`: compiles each résumé and checks rendered content, links, page
  count, entry integrity, clipping and section order against the `.typ` source (the
  `impact:` line is checked like `organization:`).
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

**Keep this file up to date** (the user asked): in the same change as any content,
structure, layout or test change, update the rules and facts below.

## Structure and layout rules
- Section order (Yale College technical résumé template, adapted for 2+ years of work):
  SUMMARY → EXPERIENCE → PROJECTS → TECHNICAL SKILLS → EDUCATION (last, one entry).
  Skills moved below projects on a hiring manager's advice (2026-12).
- Target one page each (tests allow at most 2, but one is the goal). Fit by cutting
  weak content, never by changing fonts, sizes or spacing.
- Avoid bullets whose last line holds one or two words; reword to save the line.
- Typography (user, 2026-12-07): dates use full month names and a spaced en dash
  (`June 2024 – November 2024`, `January 2022`); write `Elixir/OTP` without spaces; the
  contact line shows real URLs as its labels (`linkedin.com/in/karim-taha-6927711b8`,
  `github.com/Kariiem`) so printed copies and parsers see them.
- Summary 2–3 lines; skills at most 3 labeled lines (Languages / Tools / Skills).
- The summary leads with Karim as a person and teammate and ends with the role (user,
  2026-12-07; hiring-manager advice: companies hire people). It is in the **first
  person**: the user found the subject-less trait list ("Enjoys a good laugh...")
  artificial. Order: (1) teammate and human: "I do my best work on a team: designing
  services, debugging side by side (jokes included), pairing when it helps, and writing
  things down for whoever comes next."; (2) ease with seniors and maintainers, shown, not
  claimed: "I'm happy to ask seniors and open-source maintainers for advice." (say
  "seniors" or "open-source maintainers", never "mentors"; keep it measured); (3) the role, bridged with
  "On the technical side, I'm a software engineer with 2+ years of professional
  experience ..." (no "Backend" in the summary). Backend closes "..., now building
  event-driven systems in Elixir/OTP"; systems closes "... across compilers, emulation
  and concurrent runtimes". Never claim 2+ years *of* Elixir/OTP (sonnen is ~16 months
  as of 2026-12; the paid GSoC contracts were C and Haskell) and never 2+ years "in" each
  systems topic: "most recently/now" and "across" keep it true (fix 1 of the 2026-12-07
  review).
  Write it the way a person talks: connected sentences, everyday verbs, 3 lines, no
  stacked trait claims, humour shown (an aside) rather than stated, never the label
  "team player". Rejected as not human: "keeps the humor and good vibes up", "trades
  design questions", "Learns and ships in conversation", "Enjoys a good laugh and good
  company at work", "Never shy about asking..." (too dramatic). Test: would someone say it out loud? Watch line breaks ("2+ /
  years", "Systems-/focused"); `~` can't be used to glue words (the test compares text).
- Every EXPERIENCE entry has an `impact:` line (1–2 lines, italic, above the bullets)
  saying what Karim's role added for the users of the project: sonnen = partners /
  customers / colleagues; GSoC = the project's users and its maintainers. Not used in
  PROJECTS or EDUCATION. Keep it distinct from the bullets (no duplicated numbers).
  Angles the user chose (2026-12-07):
  - sonnen: lead with Karim's responsibility for **internal tooling** (say "internal
    tooling", not "shared libraries"); partner and customer outcomes in plain,
    non-technical words (setting up customer sites, adding batteries in bulk, batteries
    that stay correctly set up), no "aggregates", "state", "CQRS" in that line.
  - GHC: the programmer's **edit-compile-test cycle time** and LSP tooling (HLS) that
    keeps working on half-written code, stated as the aim of a prototype.
  - QEMU: better **user-mode emulation for FreeBSD jails**, achieved through **dynamic
    syscall dispatch** (the user's wording); no hello-world in this line. Don't say
    "virtualization": bsd-user is user-mode emulation and systems readers would
    challenge it (the user accepted dropping it, 2026-12-07).
- Experience bullets are outcome-first and light on technical detail: each says what
  changed for the team, project, end user or customer. Outcomes must be inferable from
  confirmed facts; no invented metrics (ask the user for real numbers first).
- GSoC entries are two bullets each (user, 2026-12-07), and no PR/commit counts ("3 PRs",
  "7 commits" were removed):
  - GHC: (1) Karim improved Happy, the parser generator, by removing deprecated work;
    (2) he adapted GHC's grammar file to Happy's new catch (synchronization) token, with
    one clause on how it works. No "draft merge request" wording, and no write-up
    bullet (the entry link is the write-up).
  - QEMU: (1) the syscall families upstreamed (stat, memory, process); (2) the C
    hello-world as the end-to-end test (static and dynamic QEMU builds), without "a good
    outcome" filler (cut 2026-12-07). Never "from the mentor's fork" (the user: it makes
    him look like a copier); no "worked through review / documented" bullet (adds no
    value).
- Backend sonnen bullets (user, 2026-12-07): partner features and bulk onboarding;
  production bug fixes; internal tooling; observability (structured JSON logging with
  Telemetry and request metadata, a shared monitoring library, Sentry alerts limited to
  final job attempts). Removed on purpose: the battery cell-pack bullet and the bullet
  with CVE patches, Sentry alert limiting and the flaky-test root cause (10,000 runs).
- The systems résumé may keep more technical detail in bullets than the backend one,
  since its readers are compiler/emulator engineers.
- Keep formatting in `resume-layout.typ` unchanged unless the user asks.

## Typst / test gotchas
- `~` is a non-breaking space in Typst: write `\~` for a literal tilde (`\~45 ms`).
- Backtick `code` renders without backticks; prefer plain text in bullets.
- The test reader is regex-based (`source_expectations`): keep `#section("TITLE")[`,
  `#entry(` with quoted title/date, `organization: [...]`, `impact: [...]` (no `]`, no
  double quotes and no `)[` inside either), one-line `- ` bullets, `*Label:* value \`
  skill rows, and a plain-paragraph SUMMARY. `normalize()` drops hyphens/dashes, joins
  `/ ` line breaks and maps `\~`; extend it rather than weakening assertions.

## Content facts (confirmed by the user; do not contradict or overclaim)
- Location line: `Cairo, Egypt (UTC+2, EU-aligned) · Open to remote roles` (open to any
  time zone, EU preferred).
- sonnen GmbH (lowercase brand): home battery storage and virtual power plants (VPP).
  Backend Engineer, Elixir/OTP, CQRS/ES, August 2025 – present. Karim was responsible
  for internal tooling there (the shared RabbitMQ client, graceful-shutdown and
  monitoring libraries; confirmed 2026-12-07).
- About Karim as a colleague (confirmed 2026-12-07): documents what he builds; works with
  colleagues on service design and debugging sessions, and pair-programs sometimes; has a
  good sense of humour and a high appreciation for good times and good vibes; is at ease
  talking with open-source maintainers and seniors.
- GSoC 2023 (QEMU, bsd-user Armv7) and GSoC 2024 (Haskell.org, GHC parse error
  recovery) were paid; list them under EXPERIENCE as "(paid contract)" and count them in
  "2+ years of professional experience" (~26 months total as of 2026-11).
- Entry links (the user's "better links", 2026-12-07, replacing the summerofcode archive
  pages): GHC = the write-up `https://gitlab.haskell.org/Kariim/ghc/-/wikis/GHC-Tolerant-Parser`;
  QEMU = `https://gitlab.com/Kariiem/qemu/-/raw/master/GSoC23.org`. Both describe the
  work, results, limits and next steps; reread them before changing those entries.
  The QEMU `/-/raw/` URL shows unrendered org markup; `/-/blob/master/GSoC23.org`
  renders it with clickable patchwork links (verified), not switched yet.
- GSoC 2024: the GHC error-recovery merge request (gitlab.haskell.org ghc/ghc !13145,
  "Draft: Towards Fault-tolerant GHC compilation pipeline") was **never merged**: it is
  still an open draft (mentor had no time; the mentor's backtracking `catch` trick in
  Happy's LALR parser made parsing O(n²)). Never claim the recovery work was merged;
  "prototype" is accurate, but the user wants no "draft merge request" wording on the
  résumés (2026-12-07). Never credit Happy's `catch`
  mechanism to Karim (confirmed: he did not write it; the write-up says it is mostly
  Sebastian Graf's work and his part was refactoring and preparing patches).
  His GHC-side work (per the write-up he authored): `catch_*` non-terminals per syntax category (decl, type, expr),
  where to put `catch` in the grammar (reduce/reduce conflict heuristic, `%shift`), and
  an error representation that reuses existing hole-style nodes (e.g. `HsUnboundVar`)
  instead of new constructors, so valid code is not flagged. Known limits (from the
  write-up): the `error` token / layout-rule interaction, no `catch` yet for imports and
  export lists, and parse errors are hidden when later stages report errors; so don't
  claim it reports every error in one go. The write-up's motivating example: a file with
  three mistakes needs three compiles with stock GHC, and HLS loses all code actions at
  the first parse error. HLS doesn't support ghc-master yet, so never claim the prototype
  works inside HLS; the dev-cycle and LSP benefits are the aim.
  His own Happy work: rewrote fixed-point/closure computations, and 3 merged PRs
  (haskell/happy #276 ArrayTarget only, #278 GHC as the only compiler, #280 refactor
  `happyDoActions`; ~566 lines deleted in the first two) removing deprecated flags and
  dead code (non-Array target, non-GHC mode), splitting `happyDoActions`, 32-bit tables.
  PR #283 "Happy catchtok" was closed unmerged. Whether the closure rewrite was part of
  the merged PRs is unconfirmed, so don't call it merged (it was dropped from the
  systems bullet on 2026-12-07 for space; restore it only separate from "merged").
- QEMU (GSoC 2023, mentor Warner Losh). Verified on qemu/qemu (2026-12-07): 7 commits
  authored by Karim (execve/fexecve, shm_open2, madvise, get_filename_from_fd, rfork with
  TARGET_RFSPAWN and the RLIM_INFINITY fix, build wiring for os-stat.c and bsd-mem.c) and
  84 commits in total carrying his Signed-off-by (mostly authored by Stacey Son, Warner
  Losh, Michal Meloun and Kyle Evans; many with Message-Ids from his address and
  Reviewed-by tags from QEMU maintainers such as Richard Henderson); the mentor's pull
  requests say "submitted by my GSoC student Karim Taha". So "upstreamed the stat,
  memory and process syscall families" is true, but never say he wrote them from
  scratch, and don't write "from the mentor's fork" (reads as copying). Not applied
  yet, the user decides (it adds numbers): "Submitted 84 bsd-user commits (stat, memory
  and process syscalls) to qemu-devel and carried them through maintainer review to
  merge; authored 7". Counts are not on the résumés now. Merged families: stat, memory
  and process syscalls. The user's framing (2026-12-07): the work improves jail
  emulation on FreeBSD through dynamic syscall dispatch; the write-up's result (QEMU
  master runs a C hello-world inside an Armv7 FreeBSD jail, static build recommended,
  dynamic also works) was the **final test, not the target**, so keep it to the test
  bullet. The broader aim (Armv7 binaries on amd64) is still phrased as "toward", not
  as finished. Work in progress / future: socket, then file-related syscalls, then
  signals and threads.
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
  dislikes it), and the user also dropped it from the backend résumé on 2026-12-07;
  don't add it back to either unless asked.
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
- Confirmed for the systems résumé's tools and skills (user, 2026-12-07): gdb, Valgrind,
  perf, POSIX, debugging and profiling. Meson was added by Claude because Karim's QEMU
  commits edit `meson.build`; ask before adding others (strace, Make, CMake, objdump,
  Rust ...).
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

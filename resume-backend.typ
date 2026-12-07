// Backend / distributed systems résumé. Edit this file directly for content;
// shared layout lives in resume-layout.typ.
// No package imports or system font installation required.
// Compile: typst compile resume-backend.typ
#import "resume-layout.typ": *
#show: resume.with(title: "Karim Taha — Resume")

#align(center)[
  #text(size: 25pt, smallcaps[Karim Taha])
  #v(2pt)
  #text(size: 11pt)[Cairo, Egypt (UTC+2, EU-aligned) · Open to remote roles]
  #v(3pt)
  #contact("phone", "tel:+201115643549", "+20-1115643549")
  #h(6pt)
  #contact(
    "email",
    "mailto:kariem.taha2.7@gmail.com",
    "kariem.taha2.7@gmail.com",
  )
  #h(6pt)
  #contact(
    "linkedin",
    "https://www.linkedin.com/in/karim-taha-6927711b8/",
    "Karim Taha",
  )
  #h(6pt)
  #contact("github", "https://github.com/Kariiem", "Kariiem")
]

#section("SUMMARY")[
  Backend engineer with 2+ years of professional experience building event-driven systems in Elixir/OTP for home-battery platforms. Learns and ships in conversation with other engineers: brings design questions to mentors and maintainers, builds shared libraries colleagues rely on, and writes up open problems so others can continue the work.
]

#section("EXPERIENCE")[
  #entry(
    "Backend Engineer (Elixir / OTP, CQRS/ES)",
    "August 2025 - Present",
    organization: [sonnen GmbH — home battery storage and virtual power plants (VPP)],
    impact: [Adds, for partners, site configuration and bulk battery onboarding; for customers, battery and site state that stays correct; for colleagues, shared libraries so no service re-solves messaging, shutdown or logging.],
  )[
    - Built partner-facing site configuration (high-tariff windows) and TSV battery onboarding on CQRS/ES (Commanded); one bad row does not block the rest of an upload.
    - Added battery cell-pack support on a TimescaleDB continuous aggregate.
    - Fixed production bugs in event-sourced aggregates (timeouts replacing state, two active sites for one battery).
    - Extracted RabbitMQ messaging, graceful shutdown and monitoring into libraries shared by several services.
    - Cut production noise and risk: patched CVEs (cowlib, cowboy, plug), limited Oban Sentry alerts to final attempts, and root-caused flaky integration tests, verified over 10,000 runs.
  ]
  #entry(
    "Parse error recovery and incrementality for GHC",
    "June 2024 - Nov 2024",
    organization: [Haskell.org — Google Summer of Code 2024 (paid contract)],
    impact: [For GHC users and editor tooling: a prototype parser that recovers from a syntax error and passes a partial syntax tree on, instead of stopping at the first mistake.],
    url: "https://gitlab.haskell.org/Kariim/ghc/-/wikis/GHC-Tolerant-Parser",
  )[
    - Built error recovery into GHC's grammar (a missing parenthesis, type or expression becomes a marked placeholder) and took the design to GHC's maintainers in a draft merge request.
    - Published results, known limits and next steps in a public write-up so others can continue the work.
    - Merged 3 PRs into Happy (GHC's parser generator), removing about 560 lines of deprecated flags and dead code.
  ]
  #entry(
    "Improving FreeBSD User Emulation of the Armv7 Architecture",
    "June 2023 - Sept 2023",
    organization: [QEMU.org — Google Summer of Code 2023 (paid contract)],
    impact: [For FreeBSD users who need Armv7 on amd64: a statically built QEMU that runs a C hello-world in an Armv7 jail.],
    url: "https://gitlab.com/Kariiem/qemu/-/raw/master/GSoC23.org",
  )[
    - Upstreamed 7 commits from the mentor's bsd-user fork into QEMU master: stat, memory and process system calls (execve/fexecve, shm_open2, madvise, rfork).
    - Worked through review with the mentor and QEMU maintainers; documented results and next steps publicly.
  ]
]

#section("PROJECTS")[
  #entry(
    "ccm",
    "2025",
    url: "https://github.com/Kariiem/ccm",
    project: true,
  )[
    - Header-only build system for C, configured in C and modeled on Zig's: runs a topologically sorted target graph as parallel compiler jobs through a fork/poll event loop, with incremental rebuilds and a self-rebuilding build script.
  ]
  #entry(
    "Lang",
    "May 2023",
    url: "https://github.com/Kariiem/Compiler",
    project: true,
  )[
    - Compiler in C for a statically typed, expression-based language: flex/bison front end, type checking, code generation.
  ]
]

#section("TECHNICAL SKILLS")[
  *Languages & frameworks:* Elixir/OTP, Phoenix, Commanded, Oban, SQL, Python, Haskell, C/C++ \
  *Infrastructure:* PostgreSQL, TimescaleDB, Redis, RabbitMQ, Kafka, Docker, Kubernetes, CI/CD, Sentry, Git, Linux \
  *Skills:* distributed systems, microservices, event-driven architecture, CQRS/ES, REST APIs, unit/integration testing
]

#section("EDUCATION")[
  #grid(
    columns: (1fr, auto),
    column-gutter: 8pt,
    align: (left, right),
    text(size: 11.5pt, weight: "bold")[Cairo University Faculty of Engineering],
    strong[August 2018 – July 2023],

    emph[BSc. Computer Engineering, Grade: Excellent], emph[Cairo, Egypt],
  )
  #v(8pt)
  #entry(
    "Self-study: Real Analysis (Terence Tao, Analysis I)",
    "2020",
    url: "https://teorth.github.io/tao-web/analysis-i.html#:~:text=Antonio%20Lara%20Ben%C3%ADtez-,Karim%20Taha,-Kent%20Van%20Vels",
    project: true,
  )[
    - Solved every exercise: built the naturals, integers, rationals and reals from the Peano axioms and axiomatic set theory (with choice), then proved limits, series, ε-δ continuity, differentiation and Riemann integration.
    - Credited by Terence Tao among the book's contributors for corrections.
  ]
]

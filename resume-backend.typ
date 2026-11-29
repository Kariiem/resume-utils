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
  Backend engineer with 2+ years of professional experience building distributed, event-driven systems: event sourcing/CQRS, message queues, background jobs, fault-tolerant concurrency and observability on PostgreSQL, in production with Elixir/OTP. Two paid Google Summer of Code contracts in compilers (GHC) and emulation (QEMU).
]

#section("TECHNICAL SKILLS")[
  *Languages & frameworks:* Elixir/OTP, Phoenix, Commanded, Oban, SQL, Python, Haskell, C/C++ \
  *Infrastructure:* PostgreSQL, TimescaleDB, Redis, RabbitMQ, Kafka, Docker, Kubernetes, CI/CD, Sentry, Git, Linux \
  *Skills:* distributed systems, microservices, event-driven architecture, CQRS/ES, REST APIs, unit/integration testing
]

#section("EXPERIENCE")[
  #entry(
    "Backend Engineer (Elixir / OTP, CQRS/ES)",
    "August 2025 - Present",
    organization: [sonnen GmbH — home battery storage and virtual power plants (VPP)],
  )[
    - Designed CQRS/ES workflows in Commanded (commands, events, projectors, process managers) for partner-facing site configuration (high-tariff windows) and partial-success battery onboarding from TSV uploads.
    - Fixed production state bugs in event-sourced aggregates: two-event sequencing so Oban-driven timeouts no longer replace state, charger-commissioning timeouts, and a bug leaving two active sites for one battery.
    - Extracted two microservices' RabbitMQ client into a shared library (producer/consumer behaviours, blocked-connection handling via Phoenix.PubSub); fixed a DOWN/continue race; propagated device error codes back.
    - Fixed shutdown races between dynamic supervisors and PubSub processes with a shared graceful-shutdown library.
    - Moved JSON logging to the OTP 26+ logger handler/filter/formatter model with Telemetry and Phoenix/Plug request metadata; extracted a shared monitoring library from two services.
    - Root-caused flaky integration tests in the battery-optimization API (an infeasible HiGHS MILP from a big-M constant, plus seed-dependent failures), verified over 10,000 runs.
    - Built battery cell-pack support on a TimescaleDB continuous aggregate; patched CVEs (cowlib, cowboy, plug), moved HTTP clients from Hackney to Finch, and limited Oban Sentry alerts to final attempts.
  ]
  #entry(
    "Parse error recovery and incrementality for GHC",
    "June 2024 - Nov 2024",
    organization: [Haskell.org — Google Summer of Code 2024 (paid contract)],
    url: "https://summerofcode.withgoogle.com/archive/2024/projects/3tNBjwL4",
  )[
    - Built fault-tolerant parsing for GHC on Happy's catch-token error recovery: resume points in GHC's grammar let the parser continue past a syntax error instead of aborting the whole pipeline.
    - Merged 3 PRs into Happy removing deprecated flags and dead code (the legacy non-Array target and non-GHC mode, \~560 lines), splitting happyDoActions and moving the parsing tables to 32-bit integers.
  ]
  #entry(
    "Improving FreeBSD User Emulation of the Armv7 Architecture",
    "June 2023 - Sept 2023",
    organization: [QEMU.org — Google Summer of Code 2023 (paid contract)],
    url: "https://summerofcode.withgoogle.com/programs/2023/projects/nPd0n4mh",
  )[
    - Extended QEMU's FreeBSD user-mode emulator (bsd-user) toward running Armv7 FreeBSD binaries on amd64 hosts.
    - Upstreamed 7 commits: execve/fexecve, shm_open2, madvise, get_filename_from_fd, rfork vfork semantics (TARGET_RFSPAWN) with an RLIM_INFINITY fix, and build wiring for os-stat.c and bsd-mem.c.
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

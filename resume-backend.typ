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
  I do my best work on a team: designing services, debugging side by side (jokes included), pairing when it helps, and writing things down for whoever comes next. I'm happy to ask seniors and open-source maintainers for advice. On the technical side, I'm a software engineer with 2+ years of professional experience building event-driven systems in Elixir/OTP.
]

#section("EXPERIENCE")[
  #entry(
    "Backend Engineer (Elixir / OTP, CQRS/ES)",
    "August 2025 - Present",
    organization: [sonnen GmbH — home battery storage and virtual power plants (VPP)],
    impact: [Responsible for internal tooling the team's services rely on (messaging, safe shutdown, monitoring). For partners: setting up customer sites and adding batteries in bulk. For customers: batteries that stay correctly set up.],
  )[
    - Built partner-facing site configuration (including high-tariff windows) and bulk battery onboarding from uploaded files; one bad row does not block the rest.
    - Added battery cell-pack support on a TimescaleDB continuous aggregate.
    - Fixed production bugs in site and battery state (timeouts overwriting state, two active sites for one battery).
    - Built internal tooling used by several services: RabbitMQ messaging, graceful shutdown and monitoring.
    - Cut production noise and risk: patched CVEs (cowlib, cowboy, plug), limited Oban Sentry alerts to final attempts, and root-caused flaky integration tests, verified over 10,000 runs.
  ]
  #entry(
    "Parse error recovery and incrementality for GHC",
    "June 2024 - Nov 2024",
    organization: [Haskell.org — Google Summer of Code 2024 (paid contract)],
    impact: [Prototyped a fault-tolerant GHC parser: the aim is a shorter edit-compile-test cycle for Haskell programmers (one compile reports more than the first syntax error) and LSP tooling (HLS) that keeps working on half-written code.],
    url: "https://gitlab.haskell.org/Kariim/ghc/-/wikis/GHC-Tolerant-Parser",
  )[
    - Improved Happy, GHC's parser generator, with upstream changes that removed deprecated flags and dead code.
    - Adapted GHC's grammar file to Happy's new catch (synchronization) token: on an unexpected token the parser skips to a marked resume point and carries on, turning broken code into a placeholder, not an abort.
  ]
  #entry(
    "Improving FreeBSD User Emulation of the Armv7 Architecture",
    "June 2023 - Sept 2023",
    organization: [QEMU.org — Google Summer of Code 2023 (paid contract)],
    impact: [Improved jail emulation and virtualization on FreeBSD through dynamic syscall dispatch, moving Armv7 FreeBSD binaries toward running on amd64 hosts.],
    url: "https://gitlab.com/Kariiem/qemu/-/raw/master/GSoC23.org",
  )[
    - Upstreamed the stat, memory and process system-call families (execve/fexecve, shm_open2, madvise, rfork and more) into QEMU's FreeBSD user-mode emulator.
    - Tested end to end with a C hello-world inside an Armv7 FreeBSD jail: it runs on QEMU master in both static and dynamic builds, a good outcome for the project.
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

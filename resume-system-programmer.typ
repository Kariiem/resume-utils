// Systems programming résumé. Edit this file directly for content;
// shared layout lives in resume-layout.typ.
// No package imports or system font installation required.
// Compile: typst compile resume-system-programmer.typ
#import "resume-layout.typ": *
#show: resume.with(title: "Karim Taha — Resume (Systems)")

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
    "linkedin.com/in/karim-taha-6927711b8",
  )
  #h(6pt)
  #contact("github", "https://github.com/Kariiem", "github.com/Kariiem")
]

#section("SUMMARY")[
  I do my best work on a team: designing services, debugging side by side (jokes included), pairing when it helps, and writing things down for whoever comes next. I'm happy to ask seniors and open-source maintainers for advice. On the technical side, I'm a software engineer with 2+ years of professional experience across compilers, emulation and concurrent runtimes.
]

#section("EXPERIENCE")[
  #entry(
    "Backend Engineer (Elixir/OTP, CQRS/ES)",
    "August 2025 – Present",
    organization: [sonnen GmbH — home battery storage and virtual power plants (VPP)],
    impact: [Responsible for the team's internal tooling (messaging, safe shutdown); keeps customers' batteries correctly set up.],
  )[
    - Built the team's graceful-shutdown tooling, fixing shutdown races between dynamic supervisors and PubSub processes.
    - Built a shared RabbitMQ client for two services and fixed a DOWN race in its consumers.
    - Fixed production state bugs in event-sourced aggregates by redesigning event emission around timeouts.
  ]
  #entry(
    "Parse error recovery and incrementality for GHC",
    "June 2024 – November 2024",
    organization: [Haskell.org — Google Summer of Code 2024 (paid contract)],
    impact: [Prototyped a fault-tolerant GHC parser: the aim is a shorter edit-compile-test cycle for Haskell programmers (one compile reports more than the first syntax error) and LSP tooling (HLS) that keeps working on half-written code.],
    url: "https://gitlab.haskell.org/Kariim/ghc/-/wikis/GHC-Tolerant-Parser",
  )[
    - Improved Happy, the parser generator: merged changes removing deprecated flags and dead code (legacy non-Array target, non-GHC mode), splitting happyDoActions and moving tables to 32-bit integers.
    - Adapted GHC's grammar file to Happy's new catch (synchronization) token: on an unexpected token the parser skips to a marked resume point and carries on, turning broken code into a hole-style placeholder, not an abort.
  ]
  #entry(
    "Improving FreeBSD User Emulation of the Armv7 Architecture",
    "June 2023 – September 2023",
    organization: [QEMU.org — Google Summer of Code 2023 (paid contract)],
    impact: [Improved user-mode emulation for FreeBSD jails through dynamic syscall dispatch, moving Armv7 FreeBSD binaries toward running on amd64 hosts.],
    url: "https://gitlab.com/Kariiem/qemu/-/raw/master/GSoC23.org",
  )[
    - Upstreamed the stat, memory and process system-call families (execve/fexecve, shm_open2, madvise, rfork); each guest call translates addresses to host, runs the host syscall and copies outputs back.
    - Tested end to end with a C hello-world in an Armv7 FreeBSD jail, on both static and dynamic QEMU builds.
  ]
]

#section("PROJECTS")[
  #entry(
    "ccm",
    "2025",
    url: "https://github.com/Kariiem/ccm",
    project: true,
  )[
    - Header-only C build system, configured in C and modeled on Zig's, whose build script recompiles itself.
    - Runs out-of-date targets (topological sort with cycle detection; mtime and command-hash checks) as parallel compiler jobs through fork, non-blocking pipes and a poll/waitpid event loop, stopping on the first failure.
  ]
  #entry(
    "Lang",
    "May 2023",
    url: "https://github.com/Kariiem/Compiler",
    project: true,
  )[
    - Compiler in C for a statically typed, expression-based language: flex/bison front end, type checking, code generation.
  ]
  #entry(
    "VHDL Pipelined-Processor",
    "January 2022",
    url: "https://github.com/EssamWisam/Pipelined-AMD-Ryzen-9",
    project: true,
  )[
    - 5-stage pipelined Harvard processor in VHDL (ModelSim) with a RISC-like ISA and 8 general registers.
  ]
]

#section("TECHNICAL SKILLS")[
  *Languages:* C, C++, Haskell, Elixir, Python, VHDL, SQL \
  *Tools:* gdb, Valgrind, perf, QEMU, FreeBSD, Linux, Meson, flex/bison, Happy, ModelSim, Git \
  *Skills:* compilers, parsing, user-mode emulation, syscalls, POSIX, concurrency, debugging, profiling, processor design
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

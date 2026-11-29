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
    "Karim Taha",
  )
  #h(6pt)
  #contact("github", "https://github.com/Kariiem", "Kariiem")
]

#section("SUMMARY")[
  Systems-focused software engineer with 2+ years of professional experience in compilers, emulation and concurrent runtimes. Two paid Google Summer of Code contracts: 7 commits upstreamed to QEMU's FreeBSD user-mode emulator, fault-tolerant parsing for GHC, and 3 merged Happy PRs. Now on production Elixir/OTP services at sonnen.
]

#section("TECHNICAL SKILLS")[
  *Languages:* C, C++, Haskell, Elixir, Python, VHDL, SQL \
  *Tools:* QEMU, FreeBSD, Linux, flex/bison, Happy, ModelSim, Git \
  *Skills:* compilers and parsing, user-mode emulation and syscalls, concurrency, processor design
]

#section("EXPERIENCE")[
  #entry(
    "Backend Engineer (Elixir / OTP, CQRS/ES)",
    "August 2025 - Present",
    organization: [sonnen GmbH — home battery storage and virtual power plants (VPP)],
  )[
    - Eliminated shutdown races between dynamic supervisors and PubSub processes and rolled a graceful-shutdown library out across services (33 files).
    - Extracted two services' RabbitMQ client into a shared library with explicit producer/consumer behaviours and blocked-connection handling; fixed a DOWN/continue race in consumers and producers.
    - Root-caused flaky tests over 10,000 runs: an infeasible HiGHS MILP (big-M constant) and seed-dependent failures.
    - Fixed production state bugs in event-sourced aggregates by redesigning event emission (two-event sequencing) around timeouts; moved JSON logging (70 files) to the OTP 26+ logger handler/filter/formatter model.
  ]
  #entry(
    "Parse error recovery and incrementality for GHC",
    "June 2024 - Nov 2024",
    organization: [Haskell.org — Google Summer of Code 2024 (paid contract)],
    url: "https://summerofcode.withgoogle.com/archive/2024/projects/3tNBjwL4",
  )[
    - Built fault-tolerant parsing for GHC, so a single syntax error need not abort the whole compilation pipeline.
    - On a parse error the generated parser shifts a catch token, so grammar authors mark explicit resume points; updated GHC's grammar to accept catch where the surrounding context allows recovery.
    - Rewrote Happy's fixed-point/closure computations; merged 3 PRs removing deprecated flags and dead code (legacy non-Array target, non-GHC mode, \~560 lines), splitting happyDoActions and moving tables to 32-bit integers.
  ]
  #entry(
    "Improving FreeBSD User Emulation of the Armv7 Architecture",
    "June 2023 - Sept 2023",
    organization: [QEMU.org — Google Summer of Code 2023 (paid contract)],
    url: "https://summerofcode.withgoogle.com/programs/2023/projects/nPd0n4mh",
  )[
    - Extended QEMU's FreeBSD user-mode emulator (bsd-user) toward running Armv7 FreeBSD binaries on amd64 hosts.
    - Emulated guest syscalls by translating guest addresses to host addresses, calling the host syscall, and copying output parameters back to guest memory.
    - Upstreamed 7 commits: execve/fexecve, shm_open2, madvise, get_filename_from_fd, rfork vfork semantics (TARGET_RFSPAWN) with an RLIM_INFINITY fix, and build wiring for os-stat.c and bsd-mem.c.
  ]
]

#section("PROJECTS")[
  #entry(
    "Lang",
    "May 2023",
    url: "https://github.com/Kariiem/Compiler",
    project: true,
  )[
    - Compiler in C for a statically typed, expression-based language, with a flex/bison front end.
    - Staged back end: symbol-table construction, type checking and code generation.
  ]
  #entry(
    "VHDL Pipelined-Processor",
    "Jan 2022",
    url: "https://github.com/EssamWisam/Pipelined-AMD-Ryzen-9",
    project: true,
  )[
    - 5-stage pipelined Harvard processor in VHDL (ModelSim): RISC-like ISA, 8 general registers, PC and SP.
    - 1 MB word-addressable memory of 16-bit words and a 32-bit data bus.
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

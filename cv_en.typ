// ─────────────────────────────────────────────
//  Sung Joo Kim — Resume (EN)  v1
//  Reverse Engineering · Decompiler Systems · Systems Tooling · AI-Native Security
// ─────────────────────────────────────────────

#set document(title: "Sung Joo Kim — Resume", author: "Sung Joo Kim")

#set page(
  paper: "a4",
  margin: (top: 1.4cm, bottom: 1.4cm, left: 1.8cm, right: 1.8cm),
  numbering: "1 / 1",
  number-align: right + bottom,
)

#set text(
  font: ("SF Pro Text", "Helvetica Neue", "Arial", "Apple Color Emoji"),
  size: 9.2pt,
  lang: "en",
)

#set par(leading: 0.62em)

// ── Palette ────────────────────────────────────
#let accent     = rgb("#059669")
#let accent-dim = rgb("#ecfdf5")
#let muted      = rgb("#64748b")
#let dark       = rgb("#0f172a")
#let divider    = rgb("#cbd5e1")
#let star-bg    = rgb("#fef9c3")
#let star-fg    = rgb("#92400e")

// ── Primitives ─────────────────────────────────
#let hrule = line(length: 100%, stroke: 0.35pt + divider)

#let section(title) = {
  block(sticky: true)[
    #v(0.36cm)
    #text(weight: "bold", size: 7.5pt, fill: accent, upper(title))
    #v(0.05cm)
    #hrule
    #v(0.16cm)
  ]
}

#let tag(t) = box(
  fill: accent-dim,
  inset: (x: 3.5pt, y: 2pt),
  radius: 3pt,
  text(fill: accent, size: 6.8pt, weight: "semibold", t)
)

#let badge(t) = box(
  fill: star-bg,
  inset: (x: 3.5pt, y: 1.5pt),
  radius: 3pt,
  text(fill: star-fg, size: 6.8pt, weight: "semibold", t)
)

#let bullet(body) = {
  grid(
    columns: (0.55em, 1fr),
    gutter: 0pt,
    text(fill: accent, size: 8.5pt, "▸"),
    text(size: 8.8pt, fill: rgb("#334155"), body),
  )
  v(0.05cm)
}

#let skill-row(cat, items) = {
  grid(
    columns: (3.2cm, 1fr),
    gutter: 0pt,
    text(weight: "semibold", size: 8.3pt, fill: dark, cat),
    text(size: 8.3pt, fill: muted, items),
  )
  v(0.08cm)
}

// ── Project block ──────────────────────────────
#let project(title: "", subtitle: "", url: "", bdg: "", tags: (), body) = {
  block(sticky: true)[
    #grid(
      columns: (1fr, auto),
      gutter: 0pt,
      [
        #text(weight: "bold", size: 10pt, fill: dark, title)
        #if bdg != "" { h(0.45em); badge(bdg) }
      ],
      align(right + horizon,
        link("https://" + url, text(fill: accent, size: 7.5pt, url)))
    )
    #v(0.04cm)
    #text(size: 8.3pt, fill: muted, style: "italic", subtitle)
    #v(0.1cm)
  ]
  body
  v(0.09cm)
  for t in tags { tag(t); h(2.5pt) }
  v(0.22cm)
}


// ══════════════════════════════════════════════
//  HEADER
// ══════════════════════════════════════════════
#align(center)[
  #text(size: 21pt, weight: "bold", fill: dark, "Sung Joo Kim")
  #v(0.12cm)
  #text(
    size: 8.8pt, weight: "semibold", fill: rgb("#334155"),
    "Reverse Engineering  ·  Decompiler Systems  ·  Systems Tooling  ·  AI-Native Security"
  )
  #v(0.05cm)
  #text(size: 8.5pt, fill: muted, "Seoul, South Korea")
  #v(0.14cm)
  #text(size: 8.3pt, fill: muted)[
    #link("mailto:developermodekorea@gmail.com")[developermodekorea\@gmail.com]
    #h(0.5em)·#h(0.5em)
    #link("https://atariboy.vercel.app")[Portfolio]
    #h(0.5em)·#h(0.5em)
    #link("https://github.com/sjkim1127")[GitHub]
    #h(0.5em)·#h(0.5em)
    #link("https://www.linkedin.com/in/sung-joo-kim-718a93303/")[LinkedIn]
  ]
]
#v(0.1cm)
#hrule


// ══════════════════════════════════════════════
//  PROFESSIONAL SUMMARY
// ══════════════════════════════════════════════
#section("Professional Summary")
#text(size: 9pt, fill: rgb("#334155"))[
  I build system tools that transform low-level program behavior into structured, traceable analysis artifacts.
  My work spans a Rust-native decompiler and reverse-engineering workspace, reproducible evaluation infrastructure, and an MCP server for AI-driven security analysis.
  I place strong emphasis on decompiler correctness, binary semantics recovery, reproducible evaluation, and clean architectural boundaries.
  I have also completed 10 paid freelance engagements across automation, MCP, and AI web agents, and have delivered hands-on software engineering instruction to non-technical learners.
]


// ══════════════════════════════════════════════
//  PROFESSIONAL EXPERIENCE
// ══════════════════════════════════════════════
#section("Professional Experience")

// ── Independent OSS ────────────────────────────
#block(sticky: true)[
  #grid(
    columns: (1fr, auto),
    gutter: 0pt,
    [
      #text(weight: "bold", size: 9.5pt, fill: dark, "Independent Open-Source Software Engineer")
      #v(0.04cm)
      #text(size: 8.3pt, fill: muted, "Independent  ·  Seoul, South Korea")
    ],
    align(right, text(fill: muted, size: 8pt, "Nov 2025 – Present")),
  )
  #v(0.1cm)
]
#bullet[Independently designed, developed, deployed, and maintained Fission, fission-benchmark, Reversecore MCP, and fossil-mcp — covering reverse engineering, decompiler systems, program analysis, and AI developer tooling]
#bullet[Defined per-project architecture boundaries, public interfaces, and output contracts; owned the full technical lifecycle from core implementation through testing, benchmarking, CI, documentation, and release]
#bullet[Established open-source operating practices including Semantic Versioning, GitHub Releases, bilingual CHANGELOGs, CI quality/security gates, contribution guides, PR review, and maintainer checklists]
#bullet[Reversecore MCP reached GitHub ★180+ and was featured by the Radare2 official project account and AISecHub; incorporated external security-engineering feedback from a Fission–Ghidra comparative evaluation into loader, SLEIGH runtime, and decompilation-quality improvements]
#v(0.2cm)

// ── Instructor ─────────────────────────────────
#block(sticky: true)[
  #grid(
    columns: (1fr, auto),
    gutter: 0pt,
    [
      #text(weight: "bold", size: 9.5pt, fill: dark, "Software Engineering Instructor & Mentor")
      #v(0.04cm)
      #text(size: 8.3pt, fill: muted, "Freelance  ·  Seoul, South Korea  ·  Hybrid")
    ],
    align(right, text(fill: muted, size: 8pt, "Jul 2025 – Present")),
  )
  #v(0.1cm)
]
#bullet[Designed and delivered a paid one-on-one software engineering program for two learners with no prior CS or development background; received a 5.0/5.0 rating on public Kmong course reviews]
#bullet[Taught practical software thinking beyond syntax — requirements analysis, software architecture, technical decision-making, and AI-assisted development workflows]
#bullet[One participant transitioned to freelance software development; the other applied their skills to launch their own business]
#v(0.2cm)

// ── Freelance SE ───────────────────────────────
#block(sticky: true)[
  #grid(
    columns: (1fr, auto),
    gutter: 0pt,
    [
      #text(weight: "bold", size: 9.5pt, fill: dark, "Freelance Software Engineer")
      #v(0.04cm)
      #text(size: 8.3pt, fill: muted)[
        Self-employed  ·  Seoul, South Korea  ·  Remote
        #h(0.4em)·#h(0.4em)
        #link("https://kmong.com/@StackOverflow")[#text(fill: accent, size: 8.3pt, "Kmong profile")]
      ]
    ],
    align(right, text(fill: muted, size: 8pt, "Mar 2025 – Oct 2025")),
  )
  #v(0.1cm)
]
#bullet[Delivered automation tools, web crawlers, custom programs, MCP servers, and AI-driven web agents via Kmong and other freelance channels; completed 10 paid engagements with 6 public client reviews all at 5.0/5.0 and 100% satisfaction]
#bullet[Translated ambiguous, non-technical client requirements into executable specifications and software structures; implemented tailored solutions through existing-system analysis or fresh architectural design]
#bullet[Proactively analyzed clients' actual workflows to surface missing features and improvement opportunities rather than implementing requests literally; owned the full project lifecycle from requirements through development, testing, delivery, and post-delivery support]
#bullet[Operated short iteration cycles to handle urgent fixes and shifting requirements — including same-day delivery cases — and consistently earned top ratings on output quality, communication, and responsiveness]


// ══════════════════════════════════════════════
//  FEATURED SYSTEMS
// ══════════════════════════════════════════════
#section("Featured Systems")


// ── Fission ────────────────────────────────────
#project(
  title: "Fission",
  subtitle: "Rust-native decompiler, AI TUI, and reverse-engineering workspace",
  url: "github.com/sjkim1127/Fission",
  tags: ("Rust", "SLEIGH", "P-Code", "NIR/HIR", "Ratatui", "Agent Tool Calling", "Concolic Execution", "TTD", "GitHub Actions"),
)[
  #text(size: 8.8pt, fill: rgb("#334155"))[
    A CLI-first reverse-engineering system built entirely in Rust — from binary loading and SLEIGH-based instruction lifting through Fission-owned NIR/HIR, semantic analysis, control-flow structuring, and pseudocode rendering — with a built-in AI agent layer for interactive exploration and analysis.
  ]
  #v(0.1cm)
  #bullet[Designed a 22-crate modular Rust workspace covering loader, static analysis, SLEIGH frontend, P-Code/NIR/HIR, structuring, rendering, automation, and dynamic analysis layers]
  #bullet[Built a Rust-native SLEIGH frontend that parses and compiles 146 specification variants across Ghidra's 38 processor families into deterministic artifacts; execution runtime and quality validation focused on x86/x86-64]
  #bullet[Developed a Ratatui-based AI TUI — streaming chat, disassembly/decompilation Code Explorer, session persistence, runtime provider/model switching, and analysis report generation unified in a single terminal workflow]
  #bullet[Implemented a multi-provider AI layer (Codex/ChatGPT, GitHub Copilot, OpenAI-compatible, Ollama) with a recursive tool-calling loop; ships 14 Fission-native analysis tools including disassembly, decompilation, xrefs, call graph, Raw P-Code, and annotation]
  #bullet[Implemented source-grounded agent context management with binary snapshots, function/address/pseudocode focus state, tool-output capping, and conversation history compaction]
  #bullet[Implemented a Pure-Rust P-Code emulator, Time-Travel Debugging, symbolic taint propagation, and bounded concolic path exploration; quality gate built on 1,300+ tests, a 160-function golden corpus, and repetitive-run determinism checks]
]


// ── fission-benchmark ──────────────────────────
#project(
  title: "fission-benchmark",
  subtitle: "Reproducible evaluation infrastructure for decompiler correctness",
  url: "github.com/sjkim1127/fission-benchmark",
  tags: ("Python", "Docker", "FastAPI", "httpx", "GitHub Actions", "Vercel", "Differential Testing"),
)[
  #text(size: 8.8pt, fill: rgb("#334155"))[
    Reproducible evaluation infrastructure that verifies semantic preservation against the original binary — not surface-level textual similarity of decompiler output.
    Live dashboard: #link("https://fission-benchmark.vercel.app")[fission-benchmark.vercel.app]
  ]
  #v(0.1cm)
  #bullet[Built a 9-decompiler adapter matrix (Fission, Ghidra, Boomerang, Radare2+r2ghidra, angr, Snowman, rev.ng, Reko, RetDec) as independent Docker services behind a uniform HTTP API, with async parallel per-binary/per-function dispatch]
  #bullet[Implemented a differential semantic oracle that maps original PE binaries into Wine, directly calls function RVAs, and compares recompiled decompilation output against per-test-case execution behavior]
  #bullet[Designed a function-boundary validation and fail-taxonomy system separating direct-function, boundary-mismatch, whole-program-output, and adapter/compile/runtime error classes]
  #bullet[Built a publication gate requiring fixed-seed dev/holdout splits, compiler/optimization-combination cross-evaluation, SHA-256-chained corpus manifest/oracle evidence/result envelopes, and an overfitting report]
  #bullet[Executed a 432-result official core matrix (36 functions × 6 compiler/optimization combinations) and produced publishable benchmark artifacts passing all dev, holdout, oracle, and provenance checks]
]



// ── Reversecore_MCP ────────────────────────────
#project(
  title: "Reversecore_MCP",
  subtitle: "AI-native reverse engineering and security analysis MCP platform",
  url: "github.com/sjkim1127/Reversecore_MCP",
  bdg: "★ 180+",
  tags: ("Python", "FastMCP", "Radare2", "r2ghidra", "angr", "YARA", "LIEF", "Volatility 3", "Docker", "Redis", "SQLite"),
)[
  #text(size: 8.8pt, fill: rgb("#334155"))[
    A Python-based security analysis platform that exposes Radare2, r2ghidra, angr, CAPA, YARA, LIEF, Volatility 3, Scapy, and other analysis engines to AI agents via natural-language workflows.
  ]
  #v(0.1cm)
  #bullet[Exposes 100+ MCP operations (analysis tasks) covering static analysis, decompilation, malware triage, vulnerability research, SAST, and memory/disk/network forensics via a plugin-based FastMCP server]
  #bullet[Designed a modular server architecture with a Radare2 connection pool, async SQLite analysis memory, Redis/arq long-running task queue, execution metrics, and an OBSERVED/INFERRED/POSSIBLE evidence classification layer]
  #bullet[Orchestrates unstable or long-running external analysis tools reliably via async subprocess streaming, bounded output capture, file-size-driven dynamic timeouts, process reaping, and error isolation]
  #bullet[Security boundary enforced by workspace path isolation (post-resolve validation), shell-free argument execution, non-root Docker, and network/CPU/memory/PID limits with security regression tests]
  #bullet[1,500+ automated tests, Python 3.10–3.12 matrix, 80% minimum coverage gate; CI security pipeline with Gitleaks, Bandit, pip-audit, and Trivy]
]



// ── fossil-mcp ─────────────────────────────────
#project(
  title: "fossil-mcp",
  subtitle: "Rust MCP server for source-grounded implementation discovery",
  url: "github.com/sjkim1127/fossil-mcp",
  tags: ("Rust", "rmcp", "tree-sitter", "SCIP", "fastembed", "sqlite-vec", "SQLite", "git2", "Tokio"),
)[
  #text(size: 8.8pt, fill: rgb("#334155"))[
    A source-grounded MCP server that clones and indexes public open-source repositories locally, enabling AI agents to retrieve the exact file, symbol, signature, line range, and neighboring call relationships for any implementation via natural-language queries.
  ]
  #v(0.1cm)
  #bullet[Designed a 5-crate Rust workspace (fossil-core/repo/indexer/search/server) with an rmcp-based stdio MCP server; Rust 2024 Edition, MSRV 1.88, Apache-2.0]
  #bullet[Extracts Rust/Python/TypeScript/JS symbols and call relationships via tree-sitter; Rust repositories prefer rust-analyzer SCIP, falling back to tree-sitter if unavailable]
  #bullet[Semantic vector search via BGE-small-en-v1.5 embeddings (384-dim) and sqlite-vec KNN; falls back to nucleo-matcher fuzzy symbol search when embeddings are absent]
  #bullet[Persists function/struct/trait/class/interface/enum/module indexes to a global SQLite store; search results include file path, line range, signature, and 1-hop calls/called-by relationships]
  #bullet[Reproducible local reference-repository management layer with shallow clone, branch/tag selection, stable repository IDs, clone reuse, and 5 GB LRU cache eviction]
  #bullet[Extensible via `LanguageParser`/`Searcher` trait boundaries; CI runs Ubuntu and macOS, Rustfmt, Clippy -D warnings, and MSRV validation]
  #bullet[Experimental analysis feature that extracts before/after structural migration patterns at function/class/method granularity by diffing changed files across Git revisions]
]


// ══════════════════════════════════════════════
//  SELECTED CONTRIBUTION
// ══════════════════════════════════════════════
#section("Selected Contribution")

#project(
  title: "MyDearest.exe",
  subtitle: "C++20 psychological-horror visual novel with an embedded reverse-engineering VM",
  url: "store.steampowered.com/app/3671770/MyDearestexe",
  bdg: "In Development",
  tags: ("C++20", "Raylib", "CMake", "VM", "Disassembler", "Objective-C++", "Win32", "Sanitizers"),
)[
  #text(size: 8.8pt, fill: rgb("#334155"))[
    An upcoming Steam title — a cross-platform C++20 psychological-horror visual novel built around a pseudo-x86 VM and assembler/disassembler-based puzzle system — where I contributed to the private codebase as a primary code contributor.
  ]
  #v(0.1cm)
  #bullet[Added VM edge-case and memory-boundary tests; performed runtime bug fixes and execution stability improvements]
  #bullet[Contributed to the English/Russian/Korean localization infrastructure and implemented a custom dubeolsik (두벌식) Korean IME using GLFW raw-key input and Unicode composition rules]
  #bullet[Collaborated on the macOS Objective-C++ and Windows Win32 platform layers, CMake build, and AddressSanitizer/UndefinedBehaviorSanitizer-based CI environment]
]


// ══════════════════════════════════════════════
#section("Technical Expertise")

#skill-row("Focus",
  "Decompiler Architecture · Binary Analysis · IR Design · Symbolic Execution · Differential Testing · Source-Grounded AI Systems")

#skill-row("Languages",
  "Rust · Python · C · C++ · TypeScript · x86/x64 Assembly")

#skill-row("RE & Security",
  "Radare2 · Ghidra · Frida · GDB · x64dbg · angr · CAPA · YARA · LIEF · Volatility 3")

#skill-row("Systems",
  "Decompilation · IR Lifting · Static/Dynamic Analysis · Concolic Execution · Data-Flow Analysis")

#skill-row("Tooling",
  "Git · GitHub Actions · Docker · Linux · MCP · tree-sitter · SCIP · SQLite")


// ══════════════════════════════════════════════
//  EDUCATION
// ══════════════════════════════════════════════
#section("Education")

#grid(
  columns: (1fr, auto),
  gutter: 0pt,
  [
    #text(weight: "semibold", size: 9.5pt, fill: dark, "Gyeongbok University")
    #h(0.4em)
    #text(size: 8.5pt, fill: muted, "· Department of Software Convergence  ·  Leave of Absence")
  ],
  align(right, text(fill: muted, size: 8pt, "Mar 2024 – Present")),
)
#v(0.08cm)
#text(size: 8.3pt, fill: muted, "Relevant coursework: Computer Architecture, Software Engineering")
#v(0.18cm)

#grid(
  columns: (1fr, auto),
  gutter: 0pt,
  [
    #text(weight: "semibold", size: 9.5pt, fill: dark, "St. Joseph's Institution International School Malaysia")
    #h(0.4em)
    #text(size: 8.5pt, fill: muted, "· Secondary School")
  ],
  align(right, text(fill: muted, size: 8pt, "2017 – 2019")),
)


// ══════════════════════════════════════════════
//  LANGUAGES
// ══════════════════════════════════════════════
#section("Languages")
#grid(
  columns: (3.2cm, 1fr, 3.2cm, 1fr),
  gutter: 0pt,
  text(weight: "semibold", size: 8.3pt, fill: dark, "Korean"),
  text(size: 8.3pt, fill: muted, "Native"),
  text(weight: "semibold", size: 8.3pt, fill: dark, "English"),
  text(size: 8.3pt, fill: muted, "Professional working proficiency"),
)

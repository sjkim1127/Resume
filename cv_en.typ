// ─────────────────────────────────────────────
//  Sung Joo Kim — Resume (EN)  v8
//  Reverse Engineering · Decompiler Systems · Program Analysis · Systems Engineering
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

#let accent     = rgb("#059669")
#let accent-dim = rgb("#ecfdf5")
#let muted      = rgb("#64748b")
#let dark       = rgb("#0f172a")
#let divider    = rgb("#cbd5e1")
#let star-bg    = rgb("#fef9c3")
#let star-fg    = rgb("#92400e")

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

#let selected-work(title: "", url: "", body) = {
  block(sticky: true)[
    #grid(
      columns: (1fr, auto),
      gutter: 0pt,
      text(weight: "bold", size: 9.2pt, fill: dark, title),
      align(right + horizon,
        link("https://" + url, text(fill: accent, size: 7.4pt, url)))
    )
    #v(0.05cm)
    #text(size: 8.5pt, fill: rgb("#334155"), body)
    #v(0.15cm)
  ]
}

// ══════════════════════════════════════════════
//  HEADER
// ══════════════════════════════════════════════
#align(center)[
  #text(size: 21pt, weight: "bold", fill: dark, "Sung Joo Kim")
  #v(0.12cm)
  #text(
    size: 8.8pt, weight: "semibold", fill: rgb("#334155"),
    "Reverse Engineering  ·  Decompiler Systems  ·  Program Analysis  ·  Systems Engineering"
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
  Independent systems engineer focused on reverse engineering, program analysis, and low-level software systems.
  I design and build decompiler infrastructure, reproducible evaluation systems, security-analysis platforms, and Rust-native media pipelines, with recurring emphasis on IR/CFG design, emulation, differential verification, and measurable correctness.
  I prioritize explicit ownership boundaries, reproducibility, and maintainable systems over feature count.
]

// ══════════════════════════════════════════════
//  FEATURED SYSTEMS
// ══════════════════════════════════════════════
#section("Featured Systems")

#project(
  title: "Fission",
  subtitle: "Rust-native decompiler and program-analysis framework",
  url: "github.com/fission-systems/Fission",
  tags: ("Rust", "SLEIGH", "P-Code", "NIR/HIR", "CFG Structuring", "Program Analysis", "Emulation", "Differential Testing"),
)[
  #text(size: 8.8pt, fill: rgb("#334155"))[
    A Rust-native decompiler and reverse-engineering workspace that owns the pipeline after Ghidra-style SLEIGH lifting: IR, midend, control-flow structuring, type recovery, rendering, and correctness gates.
  ]
  #v(0.1cm)
  #bullet[Designed a 27-crate Rust workspace with explicit ownership boundaries across loader → SLEIGH/P-Code frontend → NIR/PreHIR/HIR → normalization/structuring → decompiler output, plus emulator, solver, DIR, and analysis backends; made 125K+ SLEIGH constructor templates across 133 language variants runtime-reachable]
  #bullet[Implemented three CFG-structuring strategies — Ghidra-style CollapseStructure rules, angr/Phoenix schema match-and-fold, and DREAM reaching conditions — over a shared live shrinking `CollapseGraph`, selecting the best candidate per function using raw/normalized/post-layout quality comparison]
  #bullet[On the DecBench sample set, decompiled all 224 binaries / 250 functions and reduced explicit gotos from v0.1.9 to v0.2.x by 2,089→621 (-70.3%) in NIR and 1,983→621 (-68.7%) in HIR; on 204 functions shared with Ghidra and angr: Fission 597 / Ghidra 691 / angr 420]
  #bullet[Built an execution-differential correctness tier comparing decompiled bodies against the same machine code under `fission-emulator`, backed by per-file regression gates, 2,500+ workspace tests, and sabotage-based checks for semantic regressions]
]

#project(
  title: "fission-benchmark",
  subtitle: "Measurement architecture for reproducible decompiler evaluation",
  url: "github.com/fission-systems/fission-benchmark",
  tags: ("Python", "Docker", "FastAPI", "Semantic Oracle", "Differential Testing", "Holdout Evaluation", "Reproducibility"),
)[
  #text(size: 8.8pt, fill: rgb("#334155"))[
    Reproducible measurement system comparing decompilers under shared function-boundary, execution-oracle, corpus, and provenance contracts while separating ranking evidence from diagnostic metrics.
  ]
  #v(0.1cm)
  #bullet[Unified nine decompilers behind isolated Docker/FastAPI adapters and enforced a `(binary, address)` same-function contract; used original-binary semantic execution as the sole ranking axis while reporting coverage, boundary failures, and failure taxonomy separately]
  #bullet[Built deterministic 80/20 dev/holdout and cross-language, optimization, and ISA evaluation matrices, plus layered Ghidra parity across decode, assembly, P-Code, CFG, and function discovery with measurement-health gates for separating harness defects from decompiler regressions]
  #bullet[Designed fail-closed publication gates requiring oracle, holdout, provenance, and measurement-health evidence; generated release eval-kits binding rows, binaries, preprocessed sources, and source CFGs with SHA-256 manifests, and added a separate non-ranking DecBench-scale track covering 34K+ functions]
]

#project(
  title: "Reversecore_MCP",
  subtitle: "Security-first MCP platform for AI-driven reverse engineering",
  url: "github.com/sjkim1127/Reversecore_MCP",
  bdg: "★ 180+",
  tags: ("Python", "FastMCP", "Radare2", "angr", "YARA", "LIEF", "Volatility 3", "Docker"),
)[
  #text(size: 8.8pt, fill: rgb("#334155"))[
    Security-first analysis platform exposing Radare2, r2ghidra, angr, CAPA, YARA, LIEF, Volatility 3, and related engines to AI agents through a unified MCP interface.
  ]
  #v(0.1cm)
  #bullet[Unified 120 typed MCP tools spanning static analysis, decompilation, malware triage, vulnerability research, SAST, and memory/disk/network forensics, plus 22 guided analysis prompts and 11 URI resources in an async FastMCP server]
  #bullet[Designed shared infrastructure with a Radare2 connection pool, SQLite analysis memory, Redis/arq queue, SHA-256 cache, and evidence/resilience layers; enforced shell-free execution, TOCTOU- and symlink-aware path validation, and non-root Docker limits while maintaining 1,957 tests at 87% coverage with security-focused CI and PyPI/GHCR distribution]
  #bullet[Reached GitHub ★180+ with 18 forks; featured by the official Radare2 project account and AISecHub, with a SafeSkill security scan score of 93/100 (Verified Safe)]
]

#project(
  title: "Dioxuscut",
  subtitle: "Browser-free programmatic video rendering framework in Rust",
  url: "github.com/sjkim1127/Dioxuscut",
  tags: ("Rust", "Dioxus", "Scene Graph", "tiny-skia", "wgpu", "FFmpeg", "Taffy", "Media Pipeline"),
)[
  #text(size: 8.8pt, fill: rgb("#334155"))[
    Rust-native framework for generating video and motion graphics without a browser, spanning a native Scene IR, rasterization, media decoding, audio mixing, and encoding in one pipeline.
  ]
  #v(0.1cm)
  #bullet[Built a native scene graph, tiny-skia CPU rasterizer, and experimental wgpu GPU renderer; connected bounded-memory parallel frame rendering to an FFmpeg stdin encoding pipeline supporting H.264/H.265/VP9/AV1/ProRes/GIF and still-image output]
  #bullet[Implemented Dioxus VirtualDom mutation and CSS-subset translation into native Scene IR through Taffy block/Flexbox/Grid layout; shared one composition contract across CLI export and Player/Studio preview, with local video decoding and multi-track audio mixing]
]

// ══════════════════════════════════════════════
//  PROFESSIONAL EXPERIENCE
// ══════════════════════════════════════════════
#section("Professional Experience")

#block(sticky: true)[
  #grid(
    columns: (1fr, auto),
    gutter: 0pt,
    [
      #text(weight: "bold", size: 9.5pt, fill: dark, "Independent Software Engineer — Open Source")
      #v(0.04cm)
      #text(size: 8.3pt, fill: muted, "Independent  ·  Seoul, South Korea")
    ],
    align(right, text(fill: muted, size: 8pt, "Nov 2025 – Present")),
  )
  #v(0.1cm)
]
#bullet[Own end-to-end architecture, core implementation, testing and benchmarking, CI, documentation, and release lifecycle for public low-level and developer-tooling systems]
#bullet[Use ADRs, public/output contracts, quality gates, and release-promotion boundaries; document and revert approaches that regress measured output rather than preserving them as sunk work]
#bullet[Maintain open-source repositories with Semantic Versioning, GitHub Releases, contribution/review guides, security policy, and staged CI gates]
#v(0.2cm)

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
#bullet[Delivered 10 paid engagements across automation tools, web crawlers, custom software, MCP servers, and AI-driven web agents; all 6 public client reviews were 5.0/5.0]
#bullet[Translated non-technical requirements into executable specifications and system designs, owning delivery from requirements through implementation, testing, deployment, and support]
#v(0.2cm)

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
#bullet[Designed and delivered paid 1:1 instruction for two learners with no prior development background, covering requirements analysis, architecture, technical decision-making, and AI-assisted workflows; public course rating 5.0/5.0]

// ══════════════════════════════════════════════
//  SELECTED TECHNICAL WORK
// ══════════════════════════════════════════════
#section("Selected Technical Work")

#selected-work(
  title: "EverPlanet Client Reverse Engineering",
  url: "github.com/sjkim1127/Everplanet_Reverse_Engineering",
)[
  Reverse-engineered a discontinued 32-bit Windows game client using Ghidra, Frida, and x64dbg; traced runtime validation and network-processing paths, reconstructed proprietary packet framing/hash/IV and PIN/CHI file-decoding behavior, and built instrumentation for local server-emulation experiments.
]

#selected-work(
  title: "fossil-mcp",
  url: "github.com/sjkim1127/fossil-mcp",
)[
  Rust MCP implementation-search engine using tree-sitter/SCIP symbol and call-edge indexing, SQLite persistence, semantic/fuzzy retrieval, and source line-range reads to give AI agents source-grounded implementation candidates.
]

#selected-work(
  title: "Eon",
  url: "github.com/sjkim1127/Eon",
)[
  Rust monorepo that separates multiple deterministic rule/calculation engines into domain-owned crates behind an `eon-service` façade, with a Dioxus Web/WASM UI consuming the same typed service boundary to keep domain logic, DTOs, and presentation isolated.
]

// ══════════════════════════════════════════════
//  TECHNICAL EXPERTISE
// ══════════════════════════════════════════════
#section("Technical Expertise")

#skill-row("Focus",
  "Decompiler Architecture · Program Analysis · IR/Midend Design · CFG Structuring · Binary Analysis · Systems Engineering")
#skill-row("Languages",
  "Rust · Python · C · C++ · TypeScript · x86/x64 Assembly")
#skill-row("Program Analysis",
  "SLEIGH/P-Code · IR Lifting · Data-Flow Analysis · Type Recovery · Emulation · Symbolic/Concolic Execution")
#skill-row("RE & Security",
  "Ghidra · Radare2 · angr · Frida · CAPA · YARA · LIEF · Volatility 3 · GDB/x64dbg")
#skill-row("Graphics & Media",
  "Scene Graphs · wgpu · tiny-skia · FFmpeg · Taffy · Video/Audio Pipelines")
#skill-row("Evaluation & Infra",
  "Differential Testing · Semantic Oracles · Reproducible Evaluation · Docker · GitHub Actions · FastAPI · Linux")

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
  text(size: 8.3pt, fill: muted, "Technical reading/writing proficiency; limited spoken English"),
)
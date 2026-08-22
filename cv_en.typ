// ─────────────────────────────────────────────
//  Sung Joo Kim — Resume (EN)  v13
//  Reverse Engineering · Decompiler Systems · Program Analysis · Systems Engineering
// ─────────────────────────────────────────────

#set document(title: "Sung Joo Kim — Resume", author: "Sung Joo Kim")

#set page(
  paper: "a4",
  margin: (top: 1.3cm, bottom: 1.3cm, left: 1.7cm, right: 1.7cm),
  numbering: "1 / 1",
  number-align: right + bottom,
)

#set text(
  font: ("SF Pro Text", "Helvetica Neue", "Arial", "Liberation Sans", "Noto Sans"),
  size: 9.4pt,
  lang: "en",
)
#set par(leading: 0.58em)

#let accent     = rgb("#059669")
#let muted      = rgb("#64748b")
#let dark       = rgb("#0f172a")
#let divider    = rgb("#cbd5e1")
#let badge-bg   = rgb("#ecfdf5")
#let badge-fg   = rgb("#047857")

#let hrule = line(length: 100%, stroke: 0.35pt + divider)

#let section(title) = {
  block(sticky: true)[
    #v(0.25cm)
    #text(weight: "bold", size: 7.6pt, fill: accent, upper(title))
    #v(0.035cm)
    #hrule
    #v(0.105cm)
  ]
}

#let badge(t) = box(
  fill: badge-bg,
  inset: (x: 3.5pt, y: 1.5pt),
  radius: 3pt,
  text(fill: badge-fg, size: 6.8pt, weight: "semibold", t)
)

#let bullet(body) = {
  grid(
    columns: (0.58em, 1fr),
    gutter: 0pt,
    text(fill: accent, size: 8.5pt, "▸"),
    text(size: 8.95pt, fill: rgb("#334155"), body),
  )
  v(0.035cm)
}

#let project(title: "", subtitle: "", url: "", bdg: "", body) = {
  block(sticky: true)[
    #grid(
      columns: (1fr, auto),
      gutter: 0pt,
      [
        #text(weight: "bold", size: 10pt, fill: dark, title)
        #if bdg != "" { h(0.42em); badge(bdg) }
      ],
      align(right + horizon,
        link("https://" + url, text(fill: accent, size: 7.3pt, url)))
    )
    #v(0.015cm)
    #text(size: 8.35pt, fill: muted, style: "italic", subtitle)
    #v(0.055cm)
  ]
  body
  v(0.13cm)
}

#let role(title: "", meta: "", date: "", body) = {
  block(sticky: true)[
    #grid(
      columns: (1fr, auto),
      gutter: 0pt,
      [
        #text(weight: "bold", size: 9.45pt, fill: dark, title)
        #v(0.015cm)
        #text(size: 8.2pt, fill: muted, meta)
      ],
      align(right, text(fill: muted, size: 8pt, date)),
    )
    #v(0.055cm)
  ]
  body
  v(0.10cm)
}

#let selected-work(title: "", url: "", body) = {
  block(sticky: true)[
    #grid(
      columns: (1fr, auto),
      gutter: 0pt,
      text(weight: "bold", size: 9.05pt, fill: dark, title),
      align(right + horizon,
        link("https://" + url, text(fill: accent, size: 7.2pt, url)))
    )
    #v(0.025cm)
    #text(size: 8.55pt, fill: rgb("#334155"), body)
    #v(0.09cm)
  ]
}

#let skill-row(cat, items) = {
  grid(
    columns: (3.05cm, 1fr),
    gutter: 0pt,
    text(weight: "semibold", size: 8.25pt, fill: dark, cat),
    text(size: 8.25pt, fill: muted, items),
  )
  v(0.055cm)
}

// ══════════════════════════════════════════════
//  PAGE 1 — PROFILE + FLAGSHIP SYSTEM
// ══════════════════════════════════════════════
#align(center)[
  #text(size: 20pt, weight: "bold", fill: dark, "Sung Joo Kim")
  #v(0.07cm)
  #text(
    size: 8.8pt, weight: "semibold", fill: rgb("#334155"),
    "Reverse Engineering  ·  Decompiler Systems  ·  Program Analysis  ·  Systems Engineering"
  )
  #v(0.03cm)
  #text(size: 8.35pt, fill: muted, "Seoul, South Korea")
  #v(0.085cm)
  #text(size: 8.15pt, fill: muted)[
    #link("mailto:developermodekorea@gmail.com")[developermodekorea\@gmail.com]
    #h(0.45em)·#h(0.45em)
    #link("https://atariboy.vercel.app")[Portfolio]
    #h(0.45em)·#h(0.45em)
    #link("https://github.com/sjkim1127")[GitHub]
    #h(0.45em)·#h(0.45em)
    #link("https://www.linkedin.com/in/sung-joo-kim-718a93303/")[LinkedIn]
  ]
]
#v(0.07cm)
#hrule

#section("Professional Summary")
#text(size: 9pt, fill: rgb("#334155"))[
  Systems engineer building tools that recover and analyze program behavior from compiled binaries. Creator of Fission, a Rust-native decompiler evaluated on the public DecBench sample-set, with deeper work in program analysis, control-flow recovery, emulation, semantic validation, and reproducible benchmarking.
]

#section("Flagship System")

#project(
  title: "Fission",
  subtitle: "Rust-native decompiler and program-analysis framework",
  url: "github.com/fission-systems/Fission",
  bdg: "Publicly benchmarked · DecBench",
)[
  #bullet[Fission v0.2.1 was externally submitted, ingested, and published on DecBench's public sample-set, covering *250/250 functions* with *51/246 exact structural recoveries*, *56/250 Union*, and *66.5% compilability*]
  #bullet[Designed a 27-crate Rust pipeline spanning binary loading, SLEIGH/P-Code lifting, NIR/PreHIR/HIR, normalization, CFG structuring, emulation, solver-backed validation, and pseudocode output; also implemented Fission-owned parsers and packed runtime resources for Ghidra FID/FIDBF and GDT data]
  #bullet[Built execution-differential validation against the same machine code under `fission-emulator`, backed by per-function regression gates, sabotage checks, and 2,000+ tests across release-critical crates]
  #bullet[Built multiple CFG-structuring strategies with typed legality evidence (`RegionProof`) and fail-closed promotion across dominator/post-dominator, side-entry/exit, alias, loop, and switch constraints]
]

#section("Supporting Systems")

#project(
  title: "fission-benchmark",
  subtitle: "Reproducible decompiler evaluation and semantic-oracle infrastructure",
  url: "github.com/fission-systems/fission-benchmark",
)[
  #bullet[Unified nine decompilers behind isolated Docker/FastAPI adapters with same-function integrity, execution-oracle ranking, explicit coverage/failure accounting, and layered decode → P-Code → CFG → function-discovery parity checks]
  #bullet[Designed deterministic 80/20 dev/holdout and cross-compiler/optimization/ISA matrices plus fail-closed publication gates requiring oracle, provenance, measurement-health, and anti-overfitting evidence]
]

#project(
  title: "Reversecore_MCP",
  subtitle: "Security-first MCP platform for AI-assisted reverse engineering",
  url: "github.com/sjkim1127/Reversecore_MCP",
  bdg: "★ 180+",
)[
  #bullet[Unified 120 typed tools across Radare2/r2ghidra, angr, CAPA, YARA, LIEF, Volatility 3, and related static, malware, vulnerability, and forensic analysis engines]
  #bullet[Built pooled analysis infrastructure, SQLite memory, Redis/arq jobs, SHA-256 caching, shell-free execution, TOCTOU/symlink-aware path validation, and non-root Docker limits; maintained 1,957 tests at 87% coverage]
]

#pagebreak()

// ══════════════════════════════════════════════
//  PAGE 2 — EXPERIENCE + SELECTED WORK + SKILLS
// ══════════════════════════════════════════════
#section("Professional Experience")

#role(
  title: "Independent Software Engineer — Open Source",
  meta: "Independent  ·  Seoul, South Korea",
  date: "Nov 2025 – Present",
)[
  #bullet[Own architecture, core implementation, testing/benchmarking, CI, documentation, and release lifecycle for public low-level and developer-tooling systems; use ADRs, quality gates, and measured rollback/rejection rather than preserving regressions]
]

#role(
  title: "Technical Mentor — Freelance",
  meta: "Independent  ·  Seoul, South Korea  ·  Remote",
  date: "Jul 2025 – Present",
)[
  #bullet[Provided one-on-one software-engineering mentorship to two beginners, covering project planning, system design, testing, Git workflows, and AI-assisted development; both later applied the training professionally, one as a freelance developer and the other in an independent business]
]

#role(
  title: "Freelance Software Engineer",
  meta: "Self-employed  ·  Seoul, South Korea  ·  Remote",
  date: "Mar 2025 – Oct 2025",
)[
  #bullet[Delivered 10 paid engagements across automation, crawlers, custom software, MCP servers, and AI-driven web agents, owning requirements through deployment/support; all 6 public client reviews were 5.0/5.0]
]

#section("Selected Technical Work")

#selected-work(
  title: "EverPlanet Client Reverse Engineering",
  url: "github.com/sjkim1127/Everplanet_Reverse_Engineering",
)[
  Reverse-engineered a discontinued 32-bit Windows client with Ghidra, Frida, and x64dbg; reconstructed proprietary packet framing/hash/IV and PIN/CHI decoding behavior and built runtime instrumentation for local server-emulation experiments.
]

#selected-work(
  title: "Dioxuscut",
  url: "github.com/sjkim1127/Dioxuscut",
)[
  Rust-native programmatic video renderer with a native Scene IR, tiny-skia CPU rasterization, experimental wgpu rendering, Taffy layout, FFmpeg encode/decode, bounded-memory parallel frame rendering, and multi-track audio mixing.
]

#selected-work(
  title: "fossil-mcp",
  url: "github.com/sjkim1127/fossil-mcp",
)[
  Rust MCP implementation-search engine using tree-sitter/SCIP symbol and call-edge indexing, SQLite persistence, semantic/fuzzy retrieval, and source line-range reads for source-grounded implementation discovery.
]

#section("Technical Expertise")
#skill-row("Focus", "Decompiler Architecture · Program Analysis · IR/Midend Design · CFG Structuring · Binary Analysis · Systems Engineering")
#skill-row("Languages", "Rust · Python · C · C++ · TypeScript · x86/x64 Assembly")
#skill-row("Program Analysis & RE", "SLEIGH/P-Code · Data Flow · Type Recovery · Emulation · Symbolic/Concolic Execution · Ghidra · Radare2 · angr · Frida")
#skill-row("Engineering", "Differential Testing · Semantic Oracles · Reproducible Evaluation · Docker · GitHub Actions · FastAPI · Linux")

#section("Education & Languages")
#grid(
  columns: (1fr, auto),
  gutter: 0pt,
  [
    #text(weight: "semibold", size: 8.85pt, fill: dark, "Gyeongbok University")
    #h(0.35em)
    #text(size: 8.25pt, fill: muted, "· Department of Software Convergence · Leave of Absence")
  ],
  align(right, text(fill: muted, size: 8pt, "South Korea")),
)
#v(0.075cm)
#skill-row("Languages", "Korean — Native · English — Strong technical reading/writing; limited spoken proficiency")

// ─────────────────────────────────────────────
//  Sung Joo Kim — LinkedIn Resume Snapshot  v1
//  Landscape one-page overview optimized for LinkedIn media preview
// ─────────────────────────────────────────────

#set document(title: "Sung Joo Kim — LinkedIn Resume Snapshot", author: "Sung Joo Kim")

#set page(
  paper: "a4",
  flipped: true,
  margin: (top: 1.05cm, bottom: 0.9cm, left: 1.25cm, right: 1.25cm),
)

#set text(
  font: ("SF Pro Text", "Helvetica Neue", "Arial", "Liberation Sans", "Noto Sans"),
  size: 10.6pt,
  lang: "en",
)
#set par(leading: 0.58em)

#let accent = rgb("#059669")
#let accent-soft = rgb("#ecfdf5")
#let dark = rgb("#0f172a")
#let body = rgb("#334155")
#let muted = rgb("#64748b")
#let line-color = rgb("#cbd5e1")

#let rule = line(length: 100%, stroke: 0.45pt + line-color)

#let pill(t) = box(
  fill: accent-soft,
  inset: (x: 5pt, y: 2.5pt),
  radius: 4pt,
  text(fill: accent, size: 8.2pt, weight: "semibold", t),
)

#let bullet(content) = {
  grid(
    columns: (0.7em, 1fr),
    gutter: 1pt,
    text(fill: accent, size: 9.8pt, weight: "bold", "›"),
    text(fill: body, size: 9.7pt, content),
  )
  v(0.05cm)
}

#let mini-card(title, subtitle, content) = block(
  fill: rgb("#f8fafc"),
  stroke: 0.45pt + line-color,
  radius: 5pt,
  inset: 8pt,
)[
  #text(size: 11.2pt, weight: "bold", fill: dark, title)
  #v(0.02cm)
  #text(size: 8.6pt, style: "italic", fill: muted, subtitle)
  #v(0.08cm)
  #text(size: 9.3pt, fill: body, content)
]

// HEADER
#grid(
  columns: (1fr, auto),
  gutter: 12pt,
  align(left + horizon)[
    #text(size: 25pt, weight: "bold", fill: dark, "Sung Joo Kim")
    #v(0.08cm)
    #text(size: 11.4pt, weight: "semibold", fill: body)[
      Reverse Engineering · Decompiler Systems · Program Analysis · Rust Systems
    ]
    #v(0.08cm)
    #text(size: 9.4pt, fill: muted)[
      Seoul, South Korea  ·  #link("mailto:developermodekorea@gmail.com")[developermodekorea\@gmail.com]
      #h(0.45em)·#h(0.45em)#link("https://github.com/sjkim1127")[GitHub]
      #h(0.45em)·#h(0.45em)#link("https://www.linkedin.com/in/sung-joo-kim-718a93303/")[LinkedIn]
      #h(0.45em)·#h(0.45em)#link("https://atariboy.vercel.app")[Portfolio]
    ]
  ],
  align(right + horizon)[
    #block(fill: accent-soft, radius: 6pt, inset: (x: 10pt, y: 7pt))[
      #text(size: 9.2pt, weight: "bold", fill: accent, "OPEN TO FULLY REMOTE")
      #v(0.03cm)
      #text(size: 8.2pt, fill: muted, "Full-time · Contract · Project")
    ]
  ],
)
#v(0.14cm)
#rule
#v(0.16cm)

#text(size: 11pt, fill: body)[
  Independent systems engineer building low-level software around binary semantics, IR/CFG recovery, reproducible evaluation, security automation, and native Rust pipelines. I optimize for explicit ownership boundaries, measurable correctness, and systems that remain inspectable under failure.
]
#v(0.18cm)

// SIGNAL STRIP
#grid(
  columns: (1fr, 1fr, 1fr, 1fr),
  gutter: 8pt,
  mini-card("Fission", "Decompiler", [27 Rust crates · SLEIGH/P-Code · NIR/HIR · CFG structuring · emulator]),
  mini-card("DecBench Sample", "Measured output", [224/224 binaries · 250/250 functions · NIR gotos 2,089 → 621]),
  mini-card("Reversecore MCP", "RE / Security", [120 typed MCP tools · 1,957 tests · 87% coverage · GitHub ★180+]),
  mini-card("Rust Systems", "Broader engineering", [Dioxuscut · fossil-mcp · Eon · native rendering / indexing / WASM]),
)
#v(0.2cm)

// MAIN CONTENT
#grid(
  columns: (1.16fr, 0.84fr),
  gutter: 11pt,
  [
    #text(size: 9pt, weight: "bold", fill: accent, "FLAGSHIP SYSTEM")
    #v(0.04cm)
    #block(fill: rgb("#ffffff"), stroke: 0.65pt + line-color, radius: 6pt, inset: 10pt)[
      #grid(
        columns: (1fr, auto),
        gutter: 8pt,
        [
          #text(size: 17pt, weight: "bold", fill: dark, "Fission")
          #v(0.02cm)
          #text(size: 9.1pt, style: "italic", fill: muted, "Rust-native decompiler and program-analysis framework")
        ],
        align(right + horizon, link("https://github.com/fission-systems/Fission", text(size: 8.6pt, fill: accent, "github.com/fission-systems/Fission"))),
      )
      #v(0.12cm)
      #bullet[Owns the pipeline from loader and SLEIGH/P-Code lifting through NIR/PreHIR/HIR, normalization, control-flow structuring, type recovery, rendering, emulation, solver, and analysis backends.]
      #bullet[Implements Ghidra-style CollapseStructure, angr/Phoenix schema folding, and DREAM reaching-condition structuring over a shared live shrinking `CollapseGraph`.]
      #bullet[On the DecBench sample set, decompiled all 224 binaries / 250 functions; reduced explicit gotos from 2,089 → 621 in NIR and 1,983 → 621 in HIR versus v0.1.9.]
      #bullet[Uses execution-differential correctness against the same machine code under `fission-emulator`, backed by per-file regression gates and 2,500+ workspace tests.]
      #v(0.08cm)
      #pill("Rust") #h(3pt) #pill("SLEIGH / P-Code") #h(3pt) #pill("IR / Midend") #h(3pt) #pill("CFG Structuring") #h(3pt) #pill("Emulation")
    ]
  ],
  [
    #text(size: 9pt, weight: "bold", fill: accent, "OTHER FEATURED SYSTEMS")
    #v(0.04cm)
    #mini-card(
      "Reversecore MCP  ·  ★180+",
      "Security-first AI-assisted reverse-engineering platform",
      [Unified Radare2/r2ghidra, angr, CAPA, YARA, LIEF, Volatility 3 and related engines behind 120 typed MCP tools, with security-focused CI and evidence/resilience infrastructure.],
    )
    #v(0.08cm)
    #mini-card(
      "fission-benchmark",
      "Reproducible decompiler measurement architecture",
      [Nine decompilers behind isolated adapters; same-function contracts, original-binary semantic ranking, deterministic holdout matrices, fail-closed publication gates, and a separate 34K+ function scale track.],
    )
    #v(0.08cm)
    #mini-card(
      "Dioxuscut",
      "Browser-free programmatic video framework in Rust",
      [Native Scene IR, tiny-skia CPU rasterization, experimental wgpu rendering, Taffy layout, FFmpeg media pipelines, local video decode, and multi-track audio mixing.],
    )
  ],
)
#v(0.2cm)

// SELECTED WORK
#text(size: 9pt, weight: "bold", fill: accent, "SELECTED TECHNICAL WORK")
#v(0.05cm)
#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 8pt,
  mini-card(
    "EverPlanet Client RE",
    "Windows binary & protocol reverse engineering",
    [Ghidra · Frida · x64dbg; traced runtime/network paths, reconstructed packet framing/hash/IV and PIN/CHI decoding, and built instrumentation for local server-emulation experiments.],
  ),
  mini-card(
    "fossil-mcp",
    "Source-grounded implementation search",
    [Rust MCP server using tree-sitter/SCIP symbol and call-edge indexing, SQLite persistence, semantic/fuzzy retrieval, and precise source-range reads for coding agents.],
  ),
  mini-card(
    "Eon",
    "Typed Rust domain architecture",
    [Multi-crate deterministic calculation engines behind an `eon-service` façade, consumed by a Dioxus Web/WASM UI through the same typed boundary.],
  ),
)
#v(0.18cm)
#rule
#v(0.1cm)

#grid(
  columns: (1fr, auto),
  gutter: 10pt,
  text(size: 9.2pt, fill: muted)[
    *Core:* Rust · Python · C/C++ · x86/x64 · Ghidra · Radare2 · angr · Frida · Docker · GitHub Actions · FFmpeg · wgpu
  ],
  align(right + horizon, text(size: 9pt, fill: accent)[
    #link("https://github.com/sjkim1127")[github.com/sjkim1127]  ·  #link("https://www.linkedin.com/in/sung-joo-kim-718a93303/")[LinkedIn]
  ]),
)

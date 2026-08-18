// ─────────────────────────────────────────────
//  Sung Joo Kim — LinkedIn Resume Snapshot  v4
//  One-page landscape overview optimized for LinkedIn media preview
// ─────────────────────────────────────────────

#set document(title: "Sung Joo Kim — LinkedIn Resume Snapshot", author: "Sung Joo Kim")

#set page(
  paper: "a4",
  flipped: true,
  margin: (top: 0.75cm, bottom: 0.65cm, left: 1.0cm, right: 1.0cm),
)

#set text(
  font: ("SF Pro Text", "Helvetica Neue", "Arial", "Liberation Sans", "Noto Sans"),
  size: 10.8pt,
  lang: "en",
)
#set par(leading: 0.55em)

#let accent = rgb("#059669")
#let accent-soft = rgb("#ecfdf5")
#let dark = rgb("#0f172a")
#let body = rgb("#334155")
#let muted = rgb("#64748b")
#let line-color = rgb("#cbd5e1")
#let rule = line(length: 100%, stroke: 0.45pt + line-color)

#let bullet(content) = {
  grid(
    columns: (0.65em, 1fr),
    gutter: 1pt,
    text(fill: accent, size: 10pt, weight: "bold", "›"),
    text(fill: body, size: 9.8pt, content),
  )
  v(0.025cm)
}

#let card(title, subtitle, content) = block(
  fill: rgb("#f8fafc"),
  stroke: 0.45pt + line-color,
  radius: 5pt,
  inset: 7pt,
)[
  #text(size: 11pt, weight: "bold", fill: dark, title)
  #v(0.01cm)
  #text(size: 8.4pt, style: "italic", fill: muted, subtitle)
  #v(0.04cm)
  #text(size: 9.15pt, fill: body, content)
]

// HEADER
#grid(
  columns: (1fr, auto),
  gutter: 10pt,
  align(left + horizon)[
    #text(size: 24pt, weight: "bold", fill: dark, "Sung Joo Kim")
    #v(0.04cm)
    #text(size: 11pt, weight: "semibold", fill: body)[
      Reverse Engineering · Decompiler Systems · Program Analysis · Rust Systems
    ]
    #v(0.04cm)
    #text(size: 9.1pt, fill: muted)[
      Seoul, South Korea  ·  #link("mailto:developermodekorea@gmail.com")[developermodekorea\@gmail.com]
      #h(0.4em)·#h(0.4em)#link("https://github.com/sjkim1127")[GitHub]
      #h(0.4em)·#h(0.4em)#link("https://www.linkedin.com/in/sung-joo-kim-718a93303/")[LinkedIn]
      #h(0.4em)·#h(0.4em)#link("https://atariboy.vercel.app")[Portfolio]
    ]
  ],
  align(right + horizon)[
    #block(fill: accent-soft, radius: 6pt, inset: (x: 10pt, y: 7pt))[
      #text(size: 9pt, weight: "bold", fill: accent, "OPEN TO FULLY REMOTE")
      #v(0.015cm)
      #text(size: 8pt, fill: muted, "Full-time · Contract · Project")
    ]
  ],
)
#v(0.09cm)
#rule
#v(0.1cm)

#text(size: 10.5pt, fill: body)[
  Independent systems engineer focused on reverse engineering, program analysis, and low-level software. I build decompiler infrastructure, security-analysis tooling, reproducible evaluation systems, and Rust-native pipelines with an emphasis on measurable correctness and explicit system boundaries.
]
#v(0.1cm)

// PRIMARY WORK
#grid(
  columns: (1.18fr, 0.82fr),
  gutter: 9pt,
  [
    #text(size: 8.8pt, weight: "bold", fill: accent, "FLAGSHIP SYSTEM")
    #v(0.025cm)
    #block(fill: rgb("#ffffff"), stroke: 0.65pt + line-color, radius: 6pt, inset: 9pt)[
      #grid(
        columns: (1fr, auto),
        gutter: 7pt,
        [
          #text(size: 16pt, weight: "bold", fill: dark, "Fission")
          #v(0.005cm)
          #text(size: 8.8pt, style: "italic", fill: muted, "Rust-native decompiler and program-analysis framework")
        ],
        align(right + horizon, link("https://github.com/fission-systems/Fission", text(size: 8.1pt, fill: accent, "github.com/fission-systems/Fission"))),
      )
      #v(0.06cm)
      #bullet[27-crate Rust workspace spanning loader → SLEIGH/P-Code → NIR/PreHIR/HIR → normalization/CFG structuring → decompiler output, plus type recovery, emulation, solver, and analysis backends.]
      #bullet[Implements Ghidra CollapseStructure, angr/Phoenix folding, and DREAM reaching-condition structuring over a shared live shrinking `CollapseGraph`.]
      #bullet[DecBench sample: all 224 binaries / 250 functions decompiled; NIR explicit gotos reduced 2,089 → 621. Execution-differential correctness is backed by 2,500+ workspace tests.]
      #v(0.045cm)
      #text(size: 8.25pt, weight: "semibold", fill: accent)[Rust · SLEIGH/P-Code · IR/Midend · CFG Structuring · Emulation · Differential Testing]
    ]
  ],
  [
    #text(size: 8.8pt, weight: "bold", fill: accent, "FEATURED SYSTEMS")
    #v(0.025cm)
    #card(
      "Reversecore MCP  ·  ★180+",
      "AI-assisted reverse engineering & security",
      [120 typed MCP tools integrating Radare2/r2ghidra, angr, CAPA, YARA, LIEF, Volatility 3 and related engines; 1,957 tests at 87% coverage.],
    )
    #v(0.05cm)
    #card(
      "fission-benchmark",
      "Reproducible decompiler evaluation",
      [Nine decompilers, same-function contracts, original-binary semantic ranking, deterministic holdout matrices, publication gates, and a 34K+ function scale track.],
    )
    #v(0.05cm)
    #card(
      "Dioxuscut",
      "Browser-free video framework in Rust",
      [Native Scene IR, tiny-skia/wgpu rendering, Taffy layout, FFmpeg media pipelines, local video decoding, and multi-track audio mixing.],
    )
  ],
)
#v(0.11cm)

// SELECTED WORK
#text(size: 8.8pt, weight: "bold", fill: accent, "SELECTED TECHNICAL WORK")
#v(0.025cm)
#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 7pt,
  card(
    "EverPlanet Client RE",
    "Windows binary & protocol reversing",
    [Ghidra · Frida · x64dbg; runtime/network tracing, packet framing/hash/IV and PIN/CHI decoding reconstruction, plus local server-emulation instrumentation.],
  ),
  card(
    "fossil-mcp",
    "Source-grounded implementation search",
    [Rust MCP server with tree-sitter/SCIP symbol and call-edge indexing, SQLite persistence, semantic/fuzzy retrieval, and precise source-range reads.],
  ),
  card(
    "Eon",
    "Typed Rust domain architecture",
    [Deterministic calculation engines split into owned crates behind an `eon-service` façade, consumed by a Dioxus Web/WASM UI through the same typed boundary.],
  ),
)
#v(0.08cm)
#rule
#v(0.05cm)

#grid(
  columns: (1fr, auto),
  gutter: 8pt,
  text(size: 8.65pt, fill: muted)[
    *Core:* Rust · Python · C/C++ · x86/x64 · Ghidra · Radare2 · angr · Frida · Docker · GitHub Actions · FFmpeg · wgpu
  ],
  align(right + horizon, text(size: 8.55pt, fill: accent)[
    #link("https://github.com/sjkim1127")[github.com/sjkim1127]  ·  #link("https://www.linkedin.com/in/sung-joo-kim-718a93303/")[LinkedIn]
  ]),
)

// ─────────────────────────────────────────────
//  Sung Joo Kim — LinkedIn Resume Snapshot  v2
//  One-page landscape overview optimized for LinkedIn media preview
// ─────────────────────────────────────────────

#set document(title: "Sung Joo Kim — LinkedIn Resume Snapshot", author: "Sung Joo Kim")

#set page(
  width: 297mm,
  height: 225mm,
  margin: (top: 0.72cm, bottom: 0.62cm, left: 1.0cm, right: 1.0cm),
)

#set text(
  font: ("SF Pro Text", "Helvetica Neue", "Arial", "Liberation Sans", "Noto Sans"),
  size: 10.1pt,
  lang: "en",
)
#set par(leading: 0.54em)

#let accent = rgb("#059669")
#let accent-soft = rgb("#ecfdf5")
#let dark = rgb("#0f172a")
#let body = rgb("#334155")
#let muted = rgb("#64748b")
#let line-color = rgb("#cbd5e1")

#let rule = line(length: 100%, stroke: 0.45pt + line-color)

#let pill(t) = box(
  fill: accent-soft,
  inset: (x: 4.5pt, y: 2pt),
  radius: 4pt,
  text(fill: accent, size: 7.9pt, weight: "semibold", t),
)

#let bullet(content) = {
  grid(
    columns: (0.65em, 1fr),
    gutter: 1pt,
    text(fill: accent, size: 9.5pt, weight: "bold", "›"),
    text(fill: body, size: 9.35pt, content),
  )
  v(0.025cm)
}

#let mini-card(title, subtitle, content) = block(
  fill: rgb("#f8fafc"),
  stroke: 0.45pt + line-color,
  radius: 5pt,
  inset: 6.5pt,
)[
  #text(size: 10.6pt, weight: "bold", fill: dark, title)
  #v(0.01cm)
  #text(size: 8.15pt, style: "italic", fill: muted, subtitle)
  #v(0.045cm)
  #text(size: 8.9pt, fill: body, content)
]

// HEADER
#grid(
  columns: (1fr, auto),
  gutter: 10pt,
  align(left + horizon)[
    #text(size: 23pt, weight: "bold", fill: dark, "Sung Joo Kim")
    #v(0.045cm)
    #text(size: 10.8pt, weight: "semibold", fill: body)[
      Reverse Engineering · Decompiler Systems · Program Analysis · Rust Systems
    ]
    #v(0.045cm)
    #text(size: 9pt, fill: muted)[
      Seoul, South Korea  ·  #link("mailto:developermodekorea@gmail.com")[developermodekorea\@gmail.com]
      #h(0.4em)·#h(0.4em)#link("https://github.com/sjkim1127")[GitHub]
      #h(0.4em)·#h(0.4em)#link("https://www.linkedin.com/in/sung-joo-kim-718a93303/")[LinkedIn]
      #h(0.4em)·#h(0.4em)#link("https://atariboy.vercel.app")[Portfolio]
    ]
  ],
  align(right + horizon)[
    #block(fill: accent-soft, radius: 6pt, inset: (x: 9pt, y: 6pt))[
      #text(size: 8.9pt, weight: "bold", fill: accent, "OPEN TO FULLY REMOTE")
      #v(0.015cm)
      #text(size: 7.9pt, fill: muted, "Full-time · Contract · Project")
    ]
  ],
)
#v(0.09cm)
#rule
#v(0.1cm)

#text(size: 10.35pt, fill: body)[
  Independent systems engineer building low-level software around binary semantics, IR/CFG recovery, reproducible evaluation, security automation, and native Rust pipelines. I prioritize measurable correctness, explicit ownership boundaries, and inspectable failure modes.
]
#v(0.12cm)

// SIGNAL STRIP
#grid(
  columns: (1fr, 1fr, 1fr, 1fr),
  gutter: 7pt,
  mini-card("Fission", "Decompiler", [27 Rust crates · SLEIGH/P-Code · NIR/HIR · CFG structuring · emulator]),
  mini-card("DecBench Sample", "Measured output", [224/224 binaries · 250/250 functions · NIR gotos 2,089 → 621]),
  mini-card("Reversecore MCP", "RE / Security", [120 typed tools · 1,957 tests · 87% coverage · GitHub ★180+]),
  mini-card("Rust Systems", "Broader engineering", [Dioxuscut · fossil-mcp · Eon · rendering / indexing / WASM]),
)
#v(0.13cm)

// MAIN CONTENT
#grid(
  columns: (1.16fr, 0.84fr),
  gutter: 9pt,
  [
    #text(size: 8.6pt, weight: "bold", fill: accent, "FLAGSHIP SYSTEM")
    #v(0.025cm)
    #block(fill: rgb("#ffffff"), stroke: 0.65pt + line-color, radius: 6pt, inset: 8pt)[
      #grid(
        columns: (1fr, auto),
        gutter: 7pt,
        [
          #text(size: 15.5pt, weight: "bold", fill: dark, "Fission")
          #v(0.01cm)
          #text(size: 8.7pt, style: "italic", fill: muted, "Rust-native decompiler and program-analysis framework")
        ],
        align(right + horizon, link("https://github.com/fission-systems/Fission", text(size: 8.1pt, fill: accent, "github.com/fission-systems/Fission"))),
      )
      #v(0.07cm)
      #bullet[Owns loader → SLEIGH/P-Code → NIR/PreHIR/HIR → normalization/structuring → output, plus type recovery, emulation, solver, and analysis backends.]
      #bullet[Implements Ghidra CollapseStructure, angr/Phoenix folding, and DREAM reaching-condition structuring over a shared live shrinking `CollapseGraph`.]
      #bullet[DecBench sample: all 224 binaries / 250 functions decompiled; explicit gotos reduced 2,089 → 621 in NIR and 1,983 → 621 in HIR versus v0.1.9.]
      #bullet[Execution-differential correctness against the same machine code under `fission-emulator`, with per-file regression gates and 2,500+ workspace tests.]
      #v(0.045cm)
      #pill("Rust") #h(2.5pt) #pill("SLEIGH / P-Code") #h(2.5pt) #pill("IR / Midend") #h(2.5pt) #pill("CFG Structuring") #h(2.5pt) #pill("Emulation")
    ]
  ],
  [
    #text(size: 8.6pt, weight: "bold", fill: accent, "OTHER FEATURED SYSTEMS")
    #v(0.025cm)
    #mini-card(
      "Reversecore MCP  ·  ★180+",
      "AI-assisted reverse engineering & security",
      [Radare2/r2ghidra, angr, CAPA, YARA, LIEF, Volatility 3 and related engines exposed through 120 typed MCP tools with security-focused CI.],
    )
    #v(0.055cm)
    #mini-card(
      "fission-benchmark",
      "Reproducible decompiler measurement",
      [Nine decompilers, same-function contracts, original-binary semantic ranking, deterministic holdout matrices, fail-closed publication gates, and a 34K+ function scale track.],
    )
    #v(0.055cm)
    #mini-card(
      "Dioxuscut",
      "Browser-free video framework in Rust",
      [Native Scene IR, tiny-skia/wgpu rendering, Taffy layout, FFmpeg media pipelines, local video decoding, and multi-track audio mixing.],
    )
  ],
)
#v(0.12cm)

// SELECTED WORK
#text(size: 8.6pt, weight: "bold", fill: accent, "SELECTED TECHNICAL WORK")
#v(0.03cm)
#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 7pt,
  mini-card(
    "EverPlanet Client RE",
    "Windows binary & protocol reversing",
    [Ghidra · Frida · x64dbg; runtime/network tracing, packet framing/hash/IV and PIN/CHI decoding reconstruction, plus local server-emulation instrumentation.],
  ),
  mini-card(
    "fossil-mcp",
    "Source-grounded implementation search",
    [Rust MCP server with tree-sitter/SCIP symbol and call-edge indexing, SQLite persistence, semantic/fuzzy retrieval, and precise source-range reads.],
  ),
  mini-card(
    "Eon",
    "Typed Rust domain architecture",
    [Deterministic calculation engines split into owned crates behind an `eon-service` façade, consumed by a Dioxus Web/WASM UI through the same typed boundary.],
  ),
)
#v(0.1cm)
#rule
#v(0.06cm)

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

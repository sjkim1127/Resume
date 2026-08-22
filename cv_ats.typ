// ATS-friendly English resume: single-column, text-first layout.
#set document(title: "Sung Joo Kim — ATS Resume", author: "Sung Joo Kim")
#set page(paper: "a4", margin: 1.65cm, numbering: "1 / 1")
#set text(font: ("Liberation Sans", "Noto Sans", "Arial"), size: 10pt, lang: "en")
#set par(leading: 0.62em)

#let heading(t) = {
  v(0.22cm)
  text(weight: "bold", size: 10.5pt, t)
  v(0.04cm)
  line(length: 100%, stroke: 0.35pt)
  v(0.08cm)
}

#align(center)[
  #text(size: 18pt, weight: "bold", "Sung Joo Kim")
  #v(0.05cm)
  #text(weight: "semibold", "Reverse Engineering · Decompiler Systems · Program Analysis · Systems Engineering")
  #v(0.04cm)
  Seoul, South Korea
  #v(0.04cm)
  developermodekorea\@gmail.com · github.com/sjkim1127 · linkedin.com/in/sung-joo-kim-718a93303 · atariboy.vercel.app
]

#heading("PROFESSIONAL SUMMARY")
Systems engineer building software that recovers and analyzes program behavior from compiled binaries. Creator of Fission, a Rust-native decompiler evaluated on the public DecBench sample-set, with deeper work in program analysis, control-flow recovery, emulation, semantic validation, and reproducible benchmarking.

#heading("FLAGSHIP SYSTEM — FISSION")
#text(weight: "bold", "Fission — Rust-native decompiler and program-analysis framework")
#v(0.02cm)
github.com/fission-systems/Fission

- Fission v0.2.1 was externally submitted, ingested, and published on DecBench's public sample-set, covering 250/250 functions with 51/246 exact structural recoveries, 56/250 Union, and 66.5% compilability.
- Designed a 27-crate Rust pipeline spanning binary loading, SLEIGH/P-Code lifting, NIR/PreHIR/HIR, normalization, CFG structuring, emulation, solver-backed validation, and pseudocode output; also implemented Fission-owned parsers and packed runtime resources for Ghidra FID/FIDBF and GDT data.
- Built execution-differential validation against the same machine code under fission-emulator, backed by per-function regression gates, sabotage checks, and 2,000+ tests across release-critical crates.
- Built multiple CFG strategies with typed legality evidence (RegionProof) and fail-closed promotion across dominator/post-dominator, side-entry/exit, alias, loop, and switch constraints.

#heading("SUPPORTING SYSTEMS")
#text(weight: "bold", "fission-benchmark — Reproducible decompiler evaluation and semantic-oracle infrastructure")
#v(0.02cm)
github.com/fission-systems/fission-benchmark

- Unified nine decompilers behind isolated Docker/FastAPI adapters with same-function integrity, execution-oracle ranking, explicit coverage/failure accounting, and layered decode, P-Code, CFG, and function-discovery parity checks.
- Designed deterministic 80/20 dev/holdout and cross-compiler/optimization/ISA matrices plus fail-closed publication gates requiring oracle, provenance, measurement-health, and anti-overfitting evidence.

#v(0.08cm)
#text(weight: "bold", "Reversecore_MCP — Security-first MCP platform for AI-assisted reverse engineering · GitHub 180+ stars")
#v(0.02cm)
github.com/sjkim1127/Reversecore_MCP

- Unified 120 typed tools across Radare2/r2ghidra, angr, CAPA, YARA, LIEF, Volatility 3, and related static, malware, vulnerability, and forensic analysis engines.
- Built pooled analysis infrastructure, SQLite memory, Redis/arq jobs, SHA-256 caching, shell-free execution, TOCTOU/symlink-aware path validation, and non-root Docker limits; maintained 1,957 tests at 87% coverage.

#heading("PROFESSIONAL EXPERIENCE")
#text(weight: "bold", "Independent Software Engineer — Open Source")
Independent · Seoul, South Korea · Nov 2025 – Present

- Own architecture, core implementation, testing/benchmarking, CI, documentation, and release lifecycle for public low-level and developer-tooling systems; use ADRs, quality gates, and measured rollback/rejection rather than preserving regressions.

#v(0.08cm)
#text(weight: "bold", "Technical Mentor — Freelance")
Independent · Seoul, South Korea · Remote · Jul 2025 – Present

- Provided one-on-one software-engineering mentorship to two beginners, covering project planning, system design, testing, Git workflows, and AI-assisted development; both later applied the training professionally, one as a freelance developer and the other in an independent business.

#v(0.08cm)
#text(weight: "bold", "Freelance Software Engineer")
Self-employed · Seoul, South Korea · Remote · Mar 2025 – Oct 2025

- Delivered 10 paid engagements across automation, crawlers, custom software, MCP servers, and AI-driven web agents, owning requirements through deployment/support; all 6 public client reviews were 5.0/5.0.

#heading("SELECTED TECHNICAL WORK")
#text(weight: "bold", "EverPlanet Client Reverse Engineering")
 — Reverse-engineered a discontinued 32-bit Windows client with Ghidra, Frida, and x64dbg; reconstructed proprietary packet framing/hash/IV and PIN/CHI decoding behavior and built runtime instrumentation for local server-emulation experiments. github.com/sjkim1127/Everplanet_Reverse_Engineering

#v(0.06cm)
#text(weight: "bold", "Dioxuscut")
 — Rust-native programmatic video renderer with a native Scene IR, tiny-skia CPU rasterization, experimental wgpu rendering, Taffy layout, FFmpeg encode/decode, bounded-memory parallel frame rendering, and multi-track audio mixing. github.com/sjkim1127/Dioxuscut

#v(0.06cm)
#text(weight: "bold", "fossil-mcp")
 — Rust MCP implementation-search engine using tree-sitter/SCIP symbol and call-edge indexing, SQLite persistence, semantic/fuzzy retrieval, and source line-range reads for source-grounded implementation discovery. github.com/sjkim1127/fossil-mcp

#heading("TECHNICAL EXPERTISE")
Focus: Decompiler Architecture, Program Analysis, IR/Midend Design, CFG Structuring, Binary Analysis, Systems Engineering

Languages: Rust, Python, C, C++, TypeScript, x86/x64 Assembly

Program Analysis & RE: SLEIGH/P-Code, Data Flow, Type Recovery, Emulation, Symbolic/Concolic Execution, Ghidra, Radare2, angr, Frida

Engineering: Differential Testing, Semantic Oracles, Reproducible Evaluation, Docker, GitHub Actions, FastAPI, Linux

#heading("EDUCATION & LANGUAGES")
#text(weight: "bold", "Gyeongbok University") — Department of Software Convergence · Leave of Absence · South Korea

Korean — Native

English — Strong technical reading/writing; limited spoken proficiency
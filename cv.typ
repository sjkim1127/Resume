// ─────────────────────────────────────────────
//  Sung Joo Kim — Typst Resume  (한영 혼용)
// ─────────────────────────────────────────────

#set document(
  title: "Sung Joo Kim — Resume",
  author: "Sung Joo Kim",
)

#set page(
  paper: "a4",
  margin: (top: 1.6cm, bottom: 1.6cm, left: 1.8cm, right: 1.8cm),
)

#set text(
  font: ("Apple SD Gothic Neo", "Apple Color Emoji"),
  size: 9.5pt,
  lang: "ko",
)

// ── Color palette ──────────────────────────────
#let accent     = rgb("#00c875")
#let accent-dim = rgb("#00c87518")
#let muted      = rgb("#64748b")
#let dark       = rgb("#0f172a")
#let divider    = rgb("#cbd5e1")

// ── Thin HR ────────────────────────────────────
#let hrule = line(length: 100%, stroke: 0.4pt + divider)

// ── Section heading ────────────────────────────
#let section(title) = {
  v(0.4cm)
  text(weight: "bold", size: 8pt, fill: accent, upper(title))
  v(0.06cm)
  hrule
  v(0.18cm)
}

// ── Entry block ────────────────────────────────
//    body is passed as the last positional argument (content)
#let entry(role: "", org: "", date: "", body) = {
  grid(
    columns: (1fr, auto),
    gutter: 0pt,
    [#text(weight: "semibold", size: 9.5pt, fill: dark, role)#h(0.3em)#text(fill: muted, size: 8.5pt, "· " + org)],
    align(right, text(fill: muted, size: 8pt, date)),
  )
  v(0.1cm)
  body
  v(0.22cm)
}

// ── Bullet list ────────────────────────────────
#let bullets(items) = {
  for item in items [
    #grid(
      columns: (0.55em, 1fr),
      gutter: 0pt,
      text(fill: accent, size: 9pt, "▸"),
      text(size: 8.8pt, fill: rgb("#334155"), item),
    )
    #v(0.035cm)
  ]
}

// ── Project card ───────────────────────────────
#let project(title: "", tags: (), url: "", body) = {
  grid(
    columns: (1fr, auto),
    gutter: 0pt,
    text(weight: "semibold", size: 9.5pt, fill: dark, title),
    if url != "" { align(right, text(fill: accent, size: 7.5pt, url)) },
  )
  v(0.07cm)
  body
  v(0.07cm)
  for tag in tags [
    #box(
      fill: accent-dim,
      inset: (x: 4pt, y: 2pt),
      radius: 3pt,
      text(fill: accent, size: 7pt, weight: "semibold", tag)
    )
    #h(2pt)
  ]
  v(0.2cm)
}

// ── Skill row ──────────────────────────────────
#let skill-row(cat, items) = {
  grid(
    columns: (2.6cm, 1fr),
    gutter: 0pt,
    text(weight: "semibold", size: 8.5pt, fill: dark, cat),
    text(size: 8.5pt, fill: muted, items.join(" · ")),
  )
  v(0.09cm)
}


// ══════════════════════════════════════════════
//  HEADER
// ══════════════════════════════════════════════
#align(center)[
  #text(size: 22pt, weight: "bold", fill: dark, "김성주")
  #h(0.35em)
  #text(size: 14pt, fill: muted, "/ Sung Joo Kim")
  #v(0.15cm)
  #text(size: 9pt, fill: muted, "소프트웨어 엔지니어  ·  리버스 엔지니어  ·  서울, 대한민국")
  #v(0.16cm)
  #text(size: 8.5pt, fill: muted)[
    #link("mailto:kimsumgjoo5@gmail.com")[kimsumgjoo5\@gmail.com]
    #h(0.5em)·#h(0.5em)
    #link("https://github.com/sjkim1127")[github.com/sjkim1127]
    #h(0.5em)·#h(0.5em)
    #link("https://www.linkedin.com/in/sung-joo-kim-718a93303/")[LinkedIn]
    #h(0.5em)·#h(0.5em)
    #link("https://t.me/atariboyla")[Telegram: \@atariboyla]
  ]
]
#v(0.12cm)
#hrule


// ══════════════════════════════════════════════
//  ABOUT
// ══════════════════════════════════════════════
#section("소개 / About")
#text(size: 9pt, fill: rgb("#334155"))[
  서울 기반의 21세 소프트웨어 엔지니어로, 시스템 프로그래밍·리버스 엔지니어링·풀스택 웹 개발 분야를 독학으로 심층 탐구해 왔습니다.
  도메인과 기술 스택의 경계 없이 복잡한 문제를 주도적으로 해결하며, 현재 Rust 기반 차세대 리버스 엔지니어링 프레임워크 _Fission_을 개발 중입니다.
  원격 근무 선호 / 전 세계 협업 가능.
]


// ══════════════════════════════════════════════
//  EXPERIENCE
// ══════════════════════════════════════════════
#section("경력 / Experience")

#entry(role: "기술 교육 강사 & 멘토", org: "프리랜서 기술 교육 (Self-employed)", date: "2025.06 – 2025.10")[
  #bullets((
    "비전공자 및 입문자 대상 웹/앱 개발 및 Python 활용 기법 지도",
    "단순 AI 모방 코딩을 탈피하여 설계 원칙 기반의 지속 가능한 소프트웨어 아키텍처 교육",
    "AI 도구를 주도적으로 제어·협업하는 개발 방법론 중점 전달",
  ))
]

#entry(role: "프리랜서 소프트웨어 엔지니어", org: "크몽 (Self-employed)", date: "2025.03 – 2025.10")[
  #bullets((
    "다양한 클라이언트의 모호한 요구사항을 정밀한 설계 명세로 구체화",
    "커스텀 웹 연동 기능, 자동화 도구, 시스템 유틸리티 배포 — 높은 완성도 및 고객 만족도 달성",
  ))
]


// ══════════════════════════════════════════════
//  EDUCATION
// ══════════════════════════════════════════════
#section("학력 / Education")

#entry(role: "소프트웨어융합과 재학", org: "경복대학교", date: "2024.03 – 현재")[
  #bullets((
    "소프트웨어 공학, 시스템 아키텍처, 컴퓨터 구조 이론 탐구",
    "재학 중 오픈소스 프로젝트 및 시스템 레벨 개발 활발히 병행",
  ))
]


// ══════════════════════════════════════════════
//  PROJECTS
// ══════════════════════════════════════════════
#section("주요 프로젝트 / Projects")

#project(title: "Fission Decompiler", tags: ("Rust", "Decompiler", "Sleigh IR", "AI-assisted", "Tauri", "OSS"), url: "github.com/sjkim1127/Fission")[
  #text(size: 8.8pt, fill: rgb("#334155"))[Rust 네이티브 고성능 디컴파일 프레임워크. Sleigh 기반 명령어 리프팅, NIR/HIR 의미 보존 IR 변환, 그래프 기반 제어 흐름 복구, Codex/Copilot OAuth 기반 AI 지원 분석(fission-ai) 구현.]
]

#project(title: "Reversecore_MCP", tags: ("Python", "FastMCP", "Ghidra", "Radare2", "YARA", "Security"), url: "github.com/sjkim1127/Reversecore_MCP")[
  #text(size: 8.8pt, fill: rgb("#334155"))[AI 지원 리버스 엔지니어링을 위한 기업용 MCP 서버. Ghidra·Radare2·Capstone·YARA 통합, AI 에이전트의 자연어 기반 바이너리 분석·취약점 탐지·의사코드 복구 지원. _Radare2 공식 채널 소개._]
]

#project(title: "Eon Destiny Engine", tags: ("Rust", "WASM", "Next.js", "Tauri", "Systems Engineering"), url: "eonvedic.vercel.app")[
  #text(size: 8.8pt, fill: rgb("#334155"))[동서양 아스트로 연산(사주명리 & 베딕 점성학)을 시스템 공학 관점으로 재해석한 분석 플랫폼. Rust→WASM 컴파일, Saju-VM, Destiny TTD, BPHS 표준 베딕 엔진(Shadbala) 탑재.]
]

#project(title: "MyDearest.exe", tags: ("C++20", "Raylib", "VM/Disassembler", "Korean Automata", "Steam"), url: "store.steampowered.com/app/3671770")[
  #text(size: 8.8pt, fill: rgb("#334155"))[가상 CPU VM·디스어셈블러 환경에서 AI 소녀 코어를 리버싱하는 스팀 심리 공포 비주얼 노벨. 핵심 게임플레이 개발·런타임 최적화·버그 수정 담당. GLFW 로우 키 입력 기반 2벌식 한글 조합 오토마타 직접 구현 및 한국어 현지화 총괄.]
]


// ══════════════════════════════════════════════
//  SKILLS
// ══════════════════════════════════════════════
#section("기술 스택 / Skills")

#skill-row("시스템 & 언어",  ("Rust", "C / C++", "Java", "C#", "Python", "Assembly x86/x64", "WebAssembly", "OS Internals"))
#skill-row("리버싱 & 보안",  ("Radare2", "Ghidra", "Frida", "GDB / x64dbg", "Vuln Auditing", "Digital Forensics", "YARA"))
#skill-row("웹 & 풀스택",    ("TypeScript / JS", "React / Next.js", "Node.js", "PostgreSQL / Prisma", "GraphQL", "CSS"))
#skill-row("인프라 & 툴링",  ("Git / GitHub", "Docker", "Linux / macOS", "Vercel", "CI/CD", "MCP Server Design"))

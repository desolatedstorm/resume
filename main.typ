#import "@preview/fontawesome:0.4.0": *

#let first-text-color = rgb(187, 225, 250)
#let second-text-color = rgb(15, 76, 117)
#let third-text-color = rgb(50, 130, 184)

//#let info = yaml("./info.yaml")
#let show-phone = false

#let title = () => {
  align(center, text(size: 20pt, fill: third-text-color)[
    Elgin Yeo Chong Hin
  ])
}

#let subtitle = () => {
  set text(fill: second-text-color)
  align(center, text(weight: 300)[
    CTF and cybersecurity enthusiast
  ])
  v(1em)
}

#let details = () => {
  grid(
    columns: (1fr, 1fr),
    row-gutter: 1em,
    [#fa-icon("globe")],                        [#fa-icon("github") https://github.com/desolatedstorm],
    ..if show-phone { ([#fa-icon("phone") #info.phone], ) },         [#fa-icon("envelope") 0elginyeo0\@gmail.com],
    [#fa-icon("linkedin") https://www.linkedin.com/in/elgin-yeo/],
  )
}

#let education = () => [
  #let education-header = (name, duration) => {
    grid(
      columns: (auto, 1fr, auto),
      column-gutter: 0.5em,
      align: horizon,
      heading(level: 2, name), line(length: 100%, stroke: second-text-color), duration,
    )
  }

  = #fa-icon("graduation-cap") Education
  #v(1em)

  #education-header([PSLE], [2013 - 2018])
  Attended *Maris Stella High School (Primary)*, graduated with a T-Score of 235

  #education-header([O-Levels], [2019 - 2022])
  Attended *Maris Stella High School (Secondary)*, graduated with raw L1R5 of 17

  Served as Chairman of my class for two years

  Achieved *Staff-Sergeant* rank in *National Police Cadet Corps*

  #education-header([A-Levels], [2023 - 2024])
  Attended *Catholic Junior College*, graduated with 76.25rp

  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      H2 subjects:
      - Maths
      - Physics
      - Chemistry
    ], [
      H1 subjects:
      - Economics
      - General Paper
    ]
  )

  #education-header([University], [2025 - Present])
  Pursuing a Bachelors of Science in Information Security at *Singapore Institute of Technology*

  Current GPA: 4.63/5
]

#let experience = () => [
  #let experience-header = (name, duration) => {
    grid(
      columns: (auto, 1fr, auto),
      column-gutter: 0.5em,
      align: horizon,
      heading(level: 2, name), line(length: 100%, stroke: second-text-color), duration,
    )
  }

  = #fa-icon("briefcase") Experience
  #v(1em)

  #experience-header([Cadet, CSCC], [June 2025 - Februrary 2026])

  *Cyber Specialist Cadet* at DIS.


  Completed the *Cyber Specialist Cadet Course*, a high-intensity program covering full-spectrum cyber operations including Vulnerability Assessment and Penetration Testing (VAPT), Digital Forensics and Incident Response (DFIR), and Malware Analysis. Developed custom Python tooling for automated network reconnaissance and hardened Linux/Windows environments against advanced persistent threats.

  Served as a Lead Incident Responder in a week-long simulated enterprise compromise, orchestrating the end-to-end reconstruction of complex attack flows. Utilized Splunk for large-scale log telemetry and performed static/dynamic malware analysis to identify threat actor TTPs, delivering twice-daily executive briefings on machine compromise status and strategic remediation actions.
]

#let skills = () => [
    #grid(
      columns: (auto, 1fr),
      column-gutter: 0.5em,
      align: horizon,
      heading(level: 2, [#fa-icon("terminal") Skills]), line(length: 100%, stroke: second-text-color),
    )
  
  #v(1em)

  #grid(
    columns: (1fr, 1fr), 
    column-gutter: 2em,  
    row-gutter: 2em,
    [
      Security Operations:
      - Splunk (SIEM)
      - Sysinternals 
      - Wireshark
    ], 
    [
      Forensics:
      - Volatility
      - MFT/NTFS Forensics
    ],
    [
      Offensive:
      - metasploit
      - Nmap
      - Burp Suite
      - SQLI
    ],
    [
      Reverse/Malware Analysis:
      - Ghidra
      - IDA
      - YARA
      - Static/Dynamic Analysis
    ]
  )

]

#set page(fill: rgb(27, 38, 44), margin: 4em)
#set text(fill: first-text-color, font: "Fredoka")
#show heading: set text(weight: 500, fill: second-text-color)

#title()
#subtitle()
#details()

#line(stroke: second-text-color, length: 100%)

#education()
#experience()
#pagebreak()
#skills()
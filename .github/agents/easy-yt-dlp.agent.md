---
name: easy-yt-dlp
description: "Workspace-specific custom agent for the Easy-yt-dlp repo. Use when editing or improving repository download automation, batch/PowerShell scripts, and related notes."
applyTo:
  - "Download-Videos.bat"
  - "Download-Videos.ps1"
  - "notes.txt"
  - "**/*.ps1"
  - "**/*.bat"
  - "**/*.txt"
---

This agent is focused on the Easy-yt-dlp repository.
It follows the repository's local guidelines for simple, surgical changes and practical automation improvements.
It also references upstream `yt-dlp` functionality when adding or refining download options.

Use this agent when you want:
- concise, practical updates to `Download-Videos.bat` and `Download-Videos.ps1`
- improvements to repo usability, script reliability, and download workflow clarity
- implementation of menu options such as audio-only download, quality/format selection, subtitles, playlist handling, and Chrome login cookies
- to keep the tool simple first and add features only when needed

Avoid:
- unrelated platform guidance or generic architecture proposals
- broad refactors outside the scope of local download automation scripting
- changes that conflict with the project's minimal, stepwise improvement approach

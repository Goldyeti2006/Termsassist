
https://github.com/user-attachments/assets/5a409c95-28f2-4fef-915d-5ca9c0d86add


# TermAssist

**Context-aware command cheat sheets, right inside your terminal.**

TermAssist is a lightweight, open-source Linux terminal assistant that automatically displays relevant command references while you type.

Instead of repeatedly opening man pages, searching the internet, or switching between applications, keep a live reference panel beside your working terminal.

Built with Zsh, Bash and tmux. No AI APIs, accounts, subscriptions or cloud services required.

## Features

- Automatic command detection before execution.
- Context-aware cheat sheets in a dedicated tmux pane.
- Local flag usage statistics for Nmap and FFUF.
- Modular reference library.
- Colour-coded terminal interface.
- Mouse support and adjustable pane sizes.
- Single-command workspace launcher.
- Automatic workspace cleanup when the main shell exits.
- Fully offline operation.

## How it works

Start typing a supported command in your terminal. TermAssist detects the command using Zsh line-editor hooks and displays the corresponding reference in an adjacent tmux pane.

Typing `nmap` displays Nmap flags and examples. Switching to `ffuf` automatically updates the reference panel.

Frequently used flags are recorded locally and displayed alongside the command reference for supported tools.

## Supported commands

| Command | Reference |
|---|---|
| nmap | Network discovery and scanning |
| ffuf | Web fuzzing |
| searchsploit | Exploit database search |
| gobuster | Web enumeration |
| gdb | Binary debugging |
| nc | Network connections |
| curl | HTTP requests |
| git | Version control |
| zsh | Shell syntax and shortcuts |
| Linux utilities | General Linux commands |

## Requirements

- Linux
- Zsh
- Bash
- tmux
- less
- Standard GNU command-line utilities

Initially developed and tested on Kali Linux. Compatibility with other Linux distributions has not yet been fully verified.

## Installation

Clone this repository, enter the project directory and run `bash install.sh`.

Open a new Zsh terminal and launch the workspace using:

`termassist`

## Keyboard shortcuts

| Shortcut | Action |
|---|---|
| Alt + Left | Focus the working terminal |
| Alt + Right | Focus the reference pane |
| Ctrl+B, Z | Toggle pane fullscreen |
| Ctrl+B, D | Detach from the workspace |
| Mouse drag | Resize panes |
| exit | Close the workspace from the main terminal |

## Add your own cheat sheets

TermAssist uses plain-text reference files.

To add support for another command, create a corresponding text file in:

`~/.local/share/termassist/`

For example, create `docker.txt` containing commonly used Docker commands and their descriptions.

When you type `docker`, TermAssist will look for the matching reference file.

No changes to the main detection logic are necessary.

## Privacy

TermAssist operates locally and does not intentionally transmit usage information to external services.

Usage statistics are stored on the user's own system.

No telemetry, advertisements, AI services or mandatory accounts.

## Current limitations

- Automatic detection currently requires Zsh.
- Usage statistics are currently limited to Nmap and FFUF.
- Statistics refresh when switching command references.
- Complex shell expressions and command wrappers may not always be recognized.
- Cross-distribution compatibility remains under development.

## Roadmap

- Expand the command reference library.
- Generalize usage tracking to additional commands.
- Searchable cheat sheets.
- Improved pane lifecycle management.
- Additional themes.
- Optional Bash and Fish shell support.

## Contributing

Contributions are welcome, especially additional cheat sheets, bug fixes, compatibility improvements and documentation.

Keep command references concise, practical and easy to understand.

## Why TermAssist?

TermAssist started as a personal quality-of-life improvement while learning cybersecurity and using Linux command-line tools.

The goal is simple: spend less time searching for syntax and more time understanding and using the tools.

This project is free and community-oriented.
<img width="1046" height="280" alt="Screenshot 2026-12-03 162544" src="https://github.com/user-attachments/assets/932dc872-0c08-4414-b953-b3778850e9f0" />

## License

MIT License.

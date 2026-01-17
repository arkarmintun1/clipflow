# Clipflow

A command-line clipboard history manager built with Dart. Capture, search, and manage your clipboard history from the terminal.

## Features

- Capture text, code, URLs, and JSON with automatic type detection
- Search through clipboard history
- View full content of any item
- Statistics on clipboard usage
- Persistent storage

## Installation

```bash
dart pub get
```

## Usage

```bash
# Run directly
dart run bin/clipflow.dart [options]

# Or with FVM
fvm dart run bin/clipflow.dart [options]
```

## Commands

| Command | Short | Description |
|---------|-------|-------------|
| `--capture` | `-c` | Capture text interactively (supports multi-line, Ctrl+D to finish) |
| `--list <count>` | `-l <count>` | List recent items |
| `--view <index>` | | View full content of an item |
| `--search <query>` | `-s <query>` | Search clipboard history |
| `--delete <index>` | `-d <index>` | Delete an item |
| `--stats` | | Show statistics |
| `--clear` | | Clear all history (requires confirmation) |
| `--help` | `-h` | Show help message |
| `--version` | `-v` | Show version |

## Examples

```bash
# Capture text interactively
clipflow -c
# Then type or paste content, press Ctrl+D when done

# List last 10 items
clipflow -l 10

# Search for "function"
clipflow -s "function"

# View item at index 0
clipflow --view 0

# Delete item at index 2
clipflow -d 2

# Show statistics
clipflow --stats
```

## Content Types

Clipflow automatically detects content types:
- Text - Plain text content
- Code - Programming code snippets
- URL - Web URLs
- JSON - JSON data

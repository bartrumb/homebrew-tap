# Homebrew Tap for EdgeFetch

Official Homebrew tap for **[EdgeFetch](https://edgefetch.dev)** (`github.com/bartrumb/edgefetch`) — the self-hosted polite web scraping, search, and MCP server for AI agents (open-source MIT worker, CLI, SDKs, and site adapters; fair-source FSL-1.1 hub, MIT after two years).

## Install

```bash
brew install bartrumb/tap/edgefetch
```

Or tap first:

```bash
brew tap bartrumb/tap
brew install edgefetch
```

## Verify & Configure

```bash
edgefetch doctor
edgefetch install-mcp
```

## How it stays current

A workflow checks for a new EdgeFetch release every six hours. It downloads the archives, checks them against the release's `checksums.txt` and its GitHub build attestation, and writes the new formula with `update.sh`. Another workflow then installs it on macOS and Linux and reads a page with it.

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

All archives are SHA-256 pinned from the Ed25519-signed and GitHub SLSA-attested release on [`bartrumb/edgefetch`](https://github.com/bartrumb/edgefetch/releases/tag/v2.7.0).

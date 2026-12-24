# homebrew-tap

Personal Homebrew tap.

```bash
brew tap tanghong123/tap
```

## Casks

- **crux** — on-device meeting transcription & summarization for macOS.
  Records, transcribes (WhisperKit), diarizes speakers, dedups slides, and
  summarizes meetings — processing on device by default, with optional cloud
  routing for the LLM stages. Notarized; requires macOS Sonoma or newer.
  ```bash
  brew install --cask tanghong123/tap/crux
  ```
- **[kwire](https://github.com/tanghong123/kwire)** — desktop app for
  downloading whole reading lists, and entire [Open Library](https://openlibrary.org)
  series, from Library Genesis. Signed & notarized universal macOS build.
  ```bash
  brew install --cask tanghong123/tap/kwire
  ```
<!-- agent-monitor-app: written by its release step -->
- **[agent-monitor-app](https://github.com/tanghong123/claude-replay)** — Agent
  Monitor as a Mac app: watch and answer your coding agents' sessions, on this Mac
  and on others. Signed & notarized universal build; requires macOS Tahoe (26) or
  newer. Agent Monitor itself, which the app connects to, is installed apart on each
  computer your agents run on: `brew install tanghong123/tap/agent-monitor`.
  ```bash
  brew install --cask tanghong123/tap/agent-monitor-app
  ```
  If you have a cask of the same name from another tap, `brew upgrade` keeps taking it
  from that one. To move to this tap, uninstall it, then install it by its full name
  (without `--zap`, so what the app has saved stays):
  ```bash
  brew uninstall --cask agent-monitor-app
  brew install --cask tanghong123/tap/agent-monitor-app
  ```
  `brew upgrade` takes it from here afterwards. While both taps are there, always
  install it by the full name: Homebrew refuses the short one.
<!-- /agent-monitor-app -->

## Formulae

- **[kwire-cli](https://github.com/tanghong123/kwire)** — the same reading-list
  and series downloader as a terminal UI (`kwire`) plus CLI. A prebuilt universal
  binary; `--HEAD` builds from source with Rust and needs access to kwire's repository.
  ```bash
  brew install tanghong123/tap/kwire-cli
  ```
- **[rowt](https://github.com/tanghong123/rowt)** — split traffic three ways on
  macOS (a personal VLESS/AnyTLS tunnel, the corporate VPN, or direct) from one
  local sing-box proxy that coexists with the corp VPN.
  ```bash
  brew install tanghong123/tap/rowt
  ```
- **[claude-replay](https://github.com/tanghong123/claude-replay)**
  ```bash
  brew install tanghong123/tap/claude-replay
  ```

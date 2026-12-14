class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.660.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.660.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "1e87045ee1b26884e5bd049b7a48ffd49b779810b631f9c89debabe47b23e7f2"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.660.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "58cc1cf8316a1d80f65aa42905a40a6e3ad745c39747c214a9c31e4de919ae7a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.660.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ae9ccffaaf8860e16fd122483a2d8e307f200fe2056e1928389b9b1ff563369f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.660.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e0cb2e708ec8891aabfd794777646d87089439405f0b8b28a5a35287f6763b8b"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

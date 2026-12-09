class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.632.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.632.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "251469520c2a65eb504d24ef68340a8381900b58ae41069b008bb78aabe00c94"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.632.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "104350950ee22337704804290e67db2f985b1525d10f34c9b0ee4e9c00910043"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.632.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "27b401266ff238fea29df0550065233edca9d97e7a1a9bb4a2c75facef819b7c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.632.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7dd628a2855b77313fd9f0aadb2c6e2151928808b7c0ee56fd01c2a1e4034b1b"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

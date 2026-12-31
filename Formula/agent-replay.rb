class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.737.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.737.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "fb31f2a5d7140639816fc5afbe3cd55ccaa6ae5a06b18cbe3133b6121ee73688"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.737.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "812e7d20baee54d7813e6f2cb6757c6075d87963169b406d22ce3af16fde71a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.737.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f466e80263d8e4ac4fad695408add4c3950a39c4df791b716f8258ffaaef9f22"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.737.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "285f59ec5834b6f4f7e910e5080b0482ecd85580924b35cf9f5e8651776eabb9"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.698.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.698.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "e5c44d0ed6d58694da7d99d2c6827776e9807baa65edbdc9782eedf06a1aed1c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.698.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "8be076f634cb405603247ea3e29005ec6f7a69b25aa13384ca7104a4e364d957"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.698.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2e14a5ef436e916a5859758c58a7f0320bc6fce4673eeccdefa455e8df0d480b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.698.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4210bad4d65d8732a0c9011f908351ff57c05a37266a537ce9c9a5a741f87096"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

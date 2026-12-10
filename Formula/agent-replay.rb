class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.640.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.640.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "ff54e31171f397bfa0436b78cdaa7b5748724d17382befcfde94a5597692d408"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.640.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "c2bb810a2cc108c37d98d89bf2328f946bb9c42b88c0937f9b705ba5036c5acc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.640.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4b80990ef7fff281d6cf86631778fc004bc58aba84dfd89548a668449e2f8ab1"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.640.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4e6d7f9c076cc36c1d389c9c30d2a436f5e60f840337f790d2fd4e9321cb7470"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

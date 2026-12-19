class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.685.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.685.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "d1e6a0cec63460516c7f274dcbafa19f40da1a219963e938810ef16c3c659404"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.685.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "b2e905e2b290f4026b87416a2286250b0424f8f4735e640166412674b2c51232"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.685.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "26c90e8ae8f2a6691fb83f2cc81be8076646c7dc56a753bb08ecf21e05fef50f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.685.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7f5a60192b404c1b19c36176ebc6a8740ede0d35b7f65ee97480d50abe187c48"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

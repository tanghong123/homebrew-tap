class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.638.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.638.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "f7c3e92623fd6731cf1ca467169fb0e6a52f49dfc5a0a8817233a233626eafd7"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.638.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "847b7753afea4e7f0d95d67d128ac94c47e84cb994306483892dc3e07530879a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.638.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4f520669c0f19a206d36e3418bfe0f07004963d7ac074d4bb41012f56f2ef824"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.638.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "04d51568cd4d9361ca26261111e3f7ae9af7b287cd6cbbe26597dcc8023639f1"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

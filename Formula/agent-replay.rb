class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.678.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.678.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "aa51d640b1752cf8e93345544bd48734f22e09efd305c8e0c2abfa706306af47"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.678.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "fa0896bfb6f619e1f6df348ba32f30fc043599582b5629029b9a25711586d64c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.678.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cf78f13e8ee7f26da732835745f20d73d8d6c669167c3115e4dd7ca20e416992"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.678.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f5ee477afaaed453a58400f6206cb73e4bb1aaf123615933cb443dcf7b7fb2de"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

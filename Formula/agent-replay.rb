class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.602.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.602.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "810210cc378e839fc7565ad2110566512f9ac46f5e9bb553a631177fb0d97b02"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.602.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "718154a4ea1ae7f668b5f0929e47aa8302e9e216170ba37db7cada7bae057a3b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.602.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "83e56c6c3b88bd8282359aadad093ca85b2431fe707dc2fb926acc1eeeab5687"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.602.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d66f5cc4a049f63fd577c74ec2e78c69aa95fb5f64e1d4292f5ede56e87b01ba"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.606.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.606.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "a75dc35842b6d6b63b3ee697551a87209773584f7855fe82b820ebb5d4f18264"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.606.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "244909e0bb94efbdf3b15e5d9f5fd3d884d06c003b01dec7089709c3671a0bd7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.606.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fd769a36fdd6d380918235d797057bddc0c5f2b68a80039f9bfb782dcf1cb896"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.606.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3f1925e525ec63a034fa61d966a0ede496f53dc32c9f872794b4ef44f073d5b1"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

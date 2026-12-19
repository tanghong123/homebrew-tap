class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.683.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.683.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "a4d592ac2b6b5aa506f083f33ee0f96b8e54605cf2d2719bc3ad8ea87650b4b2"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.683.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "999ec3de1303e831214cffe6fa5dd43f83a2bb3467778ee52abdc6f60b462d2d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.683.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2a70bdaa41c52a352e699cfec8579cef274f299541f3571c155750876feb8627"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.683.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e1d330dd58a5ec70dc840b6456ae515fe2c7ab0fe8ac54600141bfc1d1ccfb4a"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.663.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.663.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "42f0cb2f97c6979e018a9d31200cace00bfe01b848cd8fed8c37334fca2e8557"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.663.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "2505bc40c470d22e1596ccb894b810b2ffe25f5a0778957c4b1847cc3d4640d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.663.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "67d9aa6689e7f5c146bcd4c197c2e33fd4cfe006b872afcf9bc113e4b8780027"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.663.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2c5e53be6d894c76a7097cc281c6d094db8117f7dd55955113c78df9e063ebed"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

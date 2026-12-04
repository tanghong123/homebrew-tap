class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.607.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.607.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "11e089be40a16352e596db630c9e5e40fe228185e9b5b205a33726181bd84e39"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.607.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "f9b6aa5e3668f8b484611aa48e8b452094b93dffba4cfd83f5e8d6b05363bed0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.607.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6268b5e8d5a82e1b62827d43f6971f3e4a8f3e31e7fd08e992a0ece7b5d5b9de"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.607.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5ce4617104dae7fe5379e1a241fc138ef4fd088c6b8568e261e3cae279978eb7"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

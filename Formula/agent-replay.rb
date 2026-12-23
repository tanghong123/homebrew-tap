class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.700.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.700.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "2adbd9afb251333d017592c1cb46e82599ad9379b6f3a6c3ef5b989a66f81937"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.700.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "ddb02fc9199d590c56e69535d7917a89c7bf88d9de06e6821e5c7441782803bf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.700.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b305b1a537d4cd4d72d74c5815049434f5db35d64a13edd56c081a5b3e10d1ba"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.700.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6995cf62d3f0b6ed621fa24cf63326abedf64de3161e22314330c94fd3b12ebf"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.592.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.592.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "c43022be630b85262344b897e9e08cb47f1a5278337ef1af12e827cc38edecc2"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.592.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "5789cfe66a64d901ee5c050c02b85ad5e6ad774cb27be9d1304eb2c543dd0b5a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.592.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6ec027c2a7ab979d3ec8fb225027da8db5415b87ce61ea9676f53877c903a712"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.592.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "77b671b55334ba3b1d13d4ed7d2785031c957f825b20f251f61394ce8be385e6"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

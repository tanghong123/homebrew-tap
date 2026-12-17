class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.674.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.674.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "6e5d54f1a0df2ff55ccdf2cc5f1e417d3c815a2ed67314d5d9c5de1e873cca14"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.674.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "335a723ae744b55160c9e8099dc26377bc9a04b23dd4231e6e26c94b0a96a098"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.674.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "162fdb855a85a3721ccfd5d23c9780639335a590b6f406db1e2853f2c0ae2a4c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.674.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2b0b19c1eb9d844b88346fb0164ed2ad9798b85aec68dfd7a1432a5c4250e5a8"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.583.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.583.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "198abe6978b085d77ee8d34918b1ece8376d0069e605e840da4df7ecd5d5b679"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.583.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "3c0a463bafe89c02fa2a34b27fa7cb0f6a67de51b2373cad8c69c2c4a5d59c4c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.583.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4d66d36ca967e72bd9e19db9bcf6a2bb5ae52410be092ead1c703814fc032e8e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.583.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0e974c145254c6eb2bdfea9aaafff8f6cc8624c478ab823287ab7338577d1eb4"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

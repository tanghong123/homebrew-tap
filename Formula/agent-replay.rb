class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.697.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.697.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "caca5824d324ebe89f29b8f91f43be0c53f5c0e7b860383ef517ab610fa4ca61"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.697.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "f2ff89204691180fc2c5d1e775f12a48008e4bccd33a635991fc62bad2dff34f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.697.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8d38da0abcb47ddf27953bc5fab6df598d42908d675863af3a03ff7ff4f7e783"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.697.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "28eb45b0eeb4a0c662a501a7595580057f38b16c86eed77e3e927148f3828801"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

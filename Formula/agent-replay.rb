class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.707.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.707.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "1b396ebcae462039f531168fa62ec3930b1ec777ae63890b0a765af38125fa92"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.707.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "c0437b41a0252a52926bf36a4f61c0425d3bf2d0bfe98887939e0a87e49b4ebe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.707.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "67e110986ac5aa84348e1b43a698ac2224d68fc7173fdadbadf22a1450d61e07"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.707.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c271a817d7c6ca3ce1ff13b6e11453b01dc2041ce13a1ca67960a1a10c7cabbe"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

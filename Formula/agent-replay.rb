class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.720.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.720.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "0ed9d03df8b81d9baa07a1445481565299aba712f452646202cbdc6543fb6490"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.720.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "212ef1895dea3b8e7e964c3b95d8672fea09a3a2698b33c64188e7ffacaa9d04"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.720.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c7a5954742259162496f2774ae437bf9d7c9b60e6b6a7a8458005b26049e5ee1"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.720.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "147a226ebcf6cc2de84ed2353396b0805344a8113242449ab576b48ed7de9fea"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

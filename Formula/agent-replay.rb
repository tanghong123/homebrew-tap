class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.625.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.625.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "47d917bda46509c58c9da738bed4b634a905d0c3f95cffe37869bfb674e7c153"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.625.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "d66d5389747fa6542d9fcd001148a4ea8e18f8592bd0ecbbaf7c0b3f358b079d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.625.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e402f2c1fadfc1ce271f54d526dc83a7c6097ecdf0063368bf64db2c34e68b81"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.625.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "529145b1753a29eed0937f552460d829cbea7e6fcfd61aefd60aab07e90cd567"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

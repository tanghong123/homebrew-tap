class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.738.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.738.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "4c7db884db6aead200d28473a2d1a776e0ee742517fbe84a9055a8bca98b93a5"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.738.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "9bda0cdfde1d62dfa32989da167001ce13f16e6fa75c677ab63fe86f65983dd9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.738.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "543ea36ffe8ccc55d9d6075154669b8c6a851c097cccfc67000782951e0b9f5d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.738.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ffd4d8bb1f2a63c13700703e3cc0b47e470793afb06bc6144dec782d335f085e"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

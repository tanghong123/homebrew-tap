class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.630.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.630.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "4b684f212fc68fd45e8547d1b3e8db69583aec88054f26d421c6e98a97e7ecb1"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.630.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "a8a776819c2f3bd94713b5e8233a64c4c9303a2842ce8300fe6a66dcdbbe54c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.630.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "18806195ff886892e0897ad42a8574efa202a9df44a7ffe72e51a4aedf98657a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.630.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1bd733ffc36ca47ef86d8f1362130e2e878441417785a97364d033e8cdb4e482"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

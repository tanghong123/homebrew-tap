class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.634.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.634.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "5a004c55a6ca39475c198d497fa6af5a3327b7a0306fc28dc1caa8c5b8ebe165"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.634.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "0a8ae8e82794b06a7df836775d059ee380da304f2e2aaa2dfdd98d9f64b9e487"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.634.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a5e4364d135e8cef113fd4e6df9532557eb4bc651f783bc049759a66ffab107b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.634.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f624ef79f7cb9b1a4457f2f3dc6353a8bd1399064576c7b490e96ceb1a8a73a0"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

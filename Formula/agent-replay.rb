class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.587.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.587.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "4bfc353b7790ac6d79ee3c31357d4998492125c84de017416fd4537d67b5808c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.587.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "7c8f9f8196a72b93590846cc95482eca704e946c45d570d15d94232cbdd57ea3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.587.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a02b6e4818a6d58e777b47a7580f707e7211a05fdd47a10555293dc25b9d6dc2"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.587.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d48e6015ec7f978f51a3af5135f723edc9138e25535e426cb8080fa1b95ffaed"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

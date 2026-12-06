class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.619.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.619.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "67d58c09657d1b5c52ad8252d10c875b2fbed4d871a5ac19ad11325c2b1e978f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.619.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "9f0858c2231bd9e8caca2ed1a068e7ce9aba672979475406eb996b4a6a6c8c52"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.619.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6a8de5c967ea2a58e81f62088f68437dcca58aa2aa6021a503dc41665d062a90"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.619.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "44c6237844d598e1e6f98420f631bf52830b0381cb4fca0c195cb20c7467bf58"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

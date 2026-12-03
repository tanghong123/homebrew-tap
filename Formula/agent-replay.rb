class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.605.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.605.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "31c5135b48b54c9596b7d2b54f476770b1799e7105e3fd373043afedf21c2f68"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.605.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "17ac1905c840219300230f26b9bc876f56cf6dcf6cfc23bb54e077a4dc34df69"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.605.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bf4764cb8577f7bc43b6686c948079ebf49a793caa75dd01fdfe4d14c56c2677"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.605.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "be65d520a8e5fd40623202e8a571720e8085870cfe73daad5199b86c09dcf5ca"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

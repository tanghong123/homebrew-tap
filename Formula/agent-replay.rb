class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.627.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.627.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "d911c12a58e1cb96cce50b4e927ae53b7c8283b6c6f20f705e1ab69a0966f5e9"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.627.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "cb68f0dbcd01ff9881b947bdc3067d0d625f6b45dc68636f951cd01453eaf53c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.627.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1d65254a1abccf8f79bb0b31c1437d77883e6c85a970ac7ad21caddf594a1b62"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.627.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d684cbffe8c46ded16128474aced7d42e1efdba5268d5554ccd20d80590e85ca"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.708.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.708.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "912781b0aa821c1b6c069694c5b479db058ca475550adeb15ca527a3d6070cac"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.708.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "bc6b5d4d52e8d75bfced4ca0f1d3826acca79d329ae1741f152819a2b43acd99"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.708.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "941a2f8e9126d13263d9d41bd9b07b9a909965e38550ea11a0a89e38cc1f6ff8"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.708.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5dacef84315dba244cc45fbf26c0a5f5dccc77ea228338a43df9fd1be537d6af"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

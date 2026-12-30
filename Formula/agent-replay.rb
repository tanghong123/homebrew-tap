class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.731.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.731.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "d4024c2397b821232af02a34c795278b8ebfdca9a3f9af01a24ac7c92c07c380"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.731.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "c202376c5547a9fe00dcd1df0518223d0663ec4403672015f44456dda5a6c3b8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.731.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "da474f19970e333585e09d37b11bca20693b5428a9e489a8f37552f710523a80"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.731.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bd98177e0d70cfd0852e7666663bbfcb8567d8c9ee9c57c3bd4a2b0cf1ca5c3a"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

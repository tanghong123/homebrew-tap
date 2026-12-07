class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.622.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.622.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "7ed4c0e0230571f68e3a23f3a74867fd5452bb0a0a79057f783a44c2dddd318e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.622.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "a858f1cbc2cd0ed5a4c911ed3c717d20c80f1a6ecfcd080c4b2df7bf14c72eeb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.622.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1048e09e41be3d09def798a94dcd9b4ab586d9eee4df618967cdfe97fb5f237e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.622.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "534d665ecbaaa646abc1a8d25139e37bca6fbcb13b109022c30f4b4ad5e6a812"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.590.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.590.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "44e18affae41ab101a0307de22914bc313013b0445aeae4cc141c0fbb5bd0ba5"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.590.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "f73f9a9b850f0893a55638a1777834fbac52b1d6736bcd9c9e776ec2d01ceca4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.590.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "da4bab169970242f5aed3c2d06a52a152c1d5c43e12e9e925c3f677f329435b7"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.590.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6f6d520a061a01999bf863176640eff943a63b0f6b694f938f91606847d07306"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

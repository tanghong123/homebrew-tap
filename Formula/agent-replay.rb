class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.618.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.618.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "d9b45b373519c1b2adb620bf9a2c607f50a1a27bd4b239303ef4415fc82ee2f8"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.618.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "aeba2c9b541e472a1f41af038b17c421067193384b86916238de53b3c00d9cd9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.618.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "45bb9df9893fedd034b723915b9ed6231c5de335850885f5154805aaa9121463"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.618.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "caac4ead00541a50f6bb94d509890d2576e8ea6214d4cee491aba6da46e61d13"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

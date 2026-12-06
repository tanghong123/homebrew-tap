class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.615.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.615.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "ae6825d2f24203576aab016ceb694fba0c7947b1aef0b8554e0c3ca232343cd0"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.615.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "98b55fc524482436cc2bddee8285caf69962c6b9f30489e0744782da33749081"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.615.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1b7d2a29d209ba1998a0a037b9df31d3757343f610b8675dc3b992d430ced0a0"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.615.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9f579219b2e75d1b354aea2ea7b30eed72de89edcba94e92272eb72e5030b794"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

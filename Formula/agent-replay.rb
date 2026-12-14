class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.658.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.658.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "022d54bebe974ca18026f4042197d6a5f3e01d1160d5c1886f2b9eeec0f17519"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.658.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "400dc973b0a813175464f2570a6a64993b6076f35c1b5e7442ab4bbded3eae84"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.658.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2f0437333dfb3c5b2776640e233af987736a52ca35cc1b38c06abbe0a008e2cd"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.658.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4b21db5aebc37cd5a519fe8af9fea05f1b07c5be7aa99aa1577622a94cb58c30"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

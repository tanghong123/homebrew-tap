class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.601.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.601.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "5cb7c2abadea0c97cf2086cab3388e1f6b3062c16034d4f7b1fcaa2a2052ccb3"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.601.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "5f50ade7be135fa155e9fbe49dd4e6b6e614ac4e92bbcacda92161dd7c2c60c4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.601.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5d3970ac0f45a510b46f5ebe1622356ad609e28b1dad0ae9c699aae3fca04f57"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.601.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e3a733ba4595b2b1b32131f10314a194e38ec9bf30c46d276408e931f449fd1a"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

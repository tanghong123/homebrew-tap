class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.714.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.714.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "6f6767ae10d3e30336d054b4a0d3a45ed0f216a9e6f2e3d0862b56203d638cd9"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.714.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "98a6807144421a5f2e316797b78bade269d5d501908e9f85e1deafdaf76562de"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.714.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d7873d791fc17dc81546cb8d48b3ffa6882e7ccc3aed52460835895a9bc7a5ef"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.714.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3857909df7685ff174017bd49aec272fd727eb34d60a39a1fb70ac3f7d20d170"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.728.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.728.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "029e3acb965c58f519290e1de4b4843b09df2acf255e3250e387d5de3b23474f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.728.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "5268293272a6d58dff3c4be2a221cb871a3d0f49ee716da906f8e5212da4f676"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.728.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8bd63c8f041061dd00e92930c1bf91875c1c3caf5b194fec8b46afd64983f444"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.728.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "16b549cab40850e3a5ba1b53846937fa6f926267dc524bc97c56d1640d161c88"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

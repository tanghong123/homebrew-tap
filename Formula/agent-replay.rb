class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.585.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.585.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "22688c44315949aa08eef4d7966a6334d96bd42263e32edf2e0647a34debb6ed"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.585.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "e450569e7941a694f4e8e38da4e2e713ad6a3d0cd5e7fc3137b06a22b2b342e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.585.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "10c43b4c9ce68aeb183c2de10d3b28d896692e4a3f43d0dcab0a7d63aca30d4c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.585.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "34976b95f25cdc5e4b665903bcdff9549ade050c7e88a6f57e763c34b54b0d6c"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

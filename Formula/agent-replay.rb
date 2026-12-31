class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.736.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.736.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "29e027a316311d51825fb719245b8c7ec465c2d3de46cbede4a5352276e01641"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.736.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "765272112697ad1ecb27d74becb43f2771a7f2c08c602c1423bc6df7f304a7db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.736.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cbeb2a410c3e245070c87901f6febcb600f83249488a12354a41b9988d1c25c1"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.736.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a594f991f8f61a99517ea6afd7e3d820f17879519fe648ec6d1462b52cdd2060"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

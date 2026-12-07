class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.623.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.623.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "0c37ad9f3e6a9f80cf86ba6dc6ae9c180e35022d9219bf4c411a68b214c64419"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.623.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "1863eb17e15b8c19d1be7de12dcfc92c03bf7f35f71e6d08b8d9ee808f4934f7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.623.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "23e939253d1bfa7eddf5ed27397557832bad506938db9157b376a88132b9b1e0"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.623.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "913ab67b654d199717e84ab56c1c2522ef7b294cca3fc9f14b598d9071337481"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

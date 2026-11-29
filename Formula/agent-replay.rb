class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.582.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.582.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "35ae211c020f4a00df8104e33160ed0cd0680bf668f624115e762eceb0662d33"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.582.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "9851c1f64b233e961db50ccf51a944cb4f70689485948b4bbd338b9735ae0bf9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.582.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "84fd24cc14209d9ea08a470e0f24c4f425e4d23554258604751185e6e5b72231"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.582.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5d97e3c8a092fae335100c86dda3707e3884b3c5fbe9e226993b6924e42bc945"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

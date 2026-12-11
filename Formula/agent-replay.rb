class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.644.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.644.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "7f1d2449f18cab2eaf8794e6da40ad97278a29a2314b627ab7eebb5a770b863b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.644.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "f06ef2f0b2a579897e53f40292604cdc087f70c4fe56f255fb16f7f6f89b6a71"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.644.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "012efd77947bcc5233a26d356faf42e1b4662e461217437ae63557d4cefb1e0d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.644.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f516cdb7a7fbf2e009b551f254f375964ecbe4a575cdd571e0a4a70b5b8c5f6e"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

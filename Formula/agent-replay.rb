class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.724.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.724.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "08ff5a665448b744e21c39cf1fc2c2dcd0ab64c569955595d90daccea9da46bf"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.724.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "297b1fc970573ba3573a1a65288b1e86e55b70e13b86eb2a06ddfd21adb6edc6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.724.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "34967dabbad93746ee134a6fff2dfd1d649e771c1167e7ee4d077b118e7b3640"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.724.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f286ff862b22d5fb12b7c4cf92c1a69f0fee5c9eae76430232827abaf96cf423"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

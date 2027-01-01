class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.741.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.741.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "7fb0f36a5bda95eb9bc109676d360363733b081c752a44d0f7ba055322437606"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.741.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "3392addaaffe7ddd42e1c5790c59748a05aa7862f26c75807fc244fc68223b0d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.741.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c996bb977c220285360000e4f6efbf21a3b2ef6e593c900890098e63422c30f1"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.741.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2707a5e56079fdac27336e35ef6a957935f240902c931ae6876de1bd4e9f41c6"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

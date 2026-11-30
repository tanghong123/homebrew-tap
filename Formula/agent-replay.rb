class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.584.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.584.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "d057cc4a5eec50faf9d890e6f993a8d0e59f4753f1b00f2723a100fbb41a05e0"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.584.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "52854978983518500f16a5d75fbe3957be91bc44c8e005467f73ac096d3111d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.584.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cf0379a109fdfdcf0676928de6a2a552bb20ddd981f3c2ca831dc8e556d6089c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.584.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e7b1a3f19b9b0108997c361c067ecb7d399f328f41c2efc0d6180b0d8868e5aa"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

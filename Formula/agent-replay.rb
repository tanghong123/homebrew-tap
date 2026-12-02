class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.594.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.594.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "538d96cf07ec0cae2ba781f1ce7565a3ff4289c31a392b95d17450920302cacc"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.594.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "44a036fab26b48a332cd7dba5a2035c562294331c3c06f34440359b1522a24d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.594.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "be563dedafd5289d5aa5396bb3e31d85f6ab865bdb5a8ec7b13bb9755dcf3a6c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.594.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "34b2033b473d3ba5cd90f3feb4f9b330fc25d635ba2f10633a36f5d4eeaa5076"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

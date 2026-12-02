class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.595.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.595.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "335279b90616ba7d5b13085e7a166ef8904ebee93bcd64cdb6fd77fe9ceb3153"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.595.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "2561443c8a8d8e27a4e42961094dd1c86e2859e29800134cace701826483ba30"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.595.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "56ffbaac8a47e129b651eae182fcf7a3ac8397497a2bd367bc1f0f104fc37419"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.595.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6880746dbfad4b58d65215f05fc2e41d8647dac2fbd569490eee60afcf8d96d2"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

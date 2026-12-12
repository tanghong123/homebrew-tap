class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.651.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.651.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "bc0ce0c63bc474df0bd51c845a83bc5a828ef742468d84d6e9660b66944ed457"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.651.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "1d94488dbbb305a58399b165b1dfeb260f1e67f287da9f3201640b498867067a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.651.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "76e742418fa081dfb3ac14e4a72291cafecbe5c6f0cac58ecdc44d5dc18826a4"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.651.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8881b848aed94d82c208c33a30f4b945fd99d6dd588a575349dedc02a89125dc"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

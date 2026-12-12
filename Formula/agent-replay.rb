class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.650.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.650.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "39cc02b3e34be2c04d8a46a1fb944844856a469d5cda50cd04c63d46151b2494"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.650.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "d85c2eeaf1e08619b7006d62ae8090945a6a8ba46f500c3dc833d2003a04eefb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.650.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fa613e669336eb247617399b19b01113cb26efd1414c3ac97dd602e6f44f9a25"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.650.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cb618c23bca56312e74f586f0355d6c1f16533d4e1957d85315fc9b09191160d"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

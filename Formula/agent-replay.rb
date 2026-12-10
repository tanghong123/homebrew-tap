class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.642.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.642.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "98f7f9dc48a87790c93074b3a7cd11229bad86f4a2a08434266d02d24da23a10"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.642.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "413bb6d7bacc2c52eecc1cedb4119710c75b7ef3e3dd086c7305a6985f891988"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.642.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ecd9e47210735eb13db65aa9b2e84bf322e74fad2303b384b78df1806a036565"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.642.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "52136bb2af1d46a0142f54c17223639cd1cf4e207e53abdf7d79943c58d9f94e"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.743.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.743.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "5ab673d1ef630584a6d448706d01c090c04bb34d4b17beb1a6f87023166b1248"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.743.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "bf5c6878ac8332a21fd670141a10a0db9c3a2034d8f343b7331c415595023aab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.743.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0294bcc0f0ab773d4a0d0e972e3eda01d14ee00369e9275c0520610b4df98211"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.743.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ac8ab8e3d033e5e289f9e3ad5b38d312f627e194b93cef370768079553841ce5"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

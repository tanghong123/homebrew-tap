class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.680.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.680.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "150878b3e3793185c61f303291e2e2b0abeac6271bffd86902d5e725d45e9904"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.680.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "e0d23ad1e623e52fbbf861a00b078fdc2a4f542e8d6aedb6087d7427b09b521a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.680.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f1e161af7d25be463d39a99ebe4669f77e8cdfe41731ddf0a11f0feadf6e3b0b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.680.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "12f381b5ca7e756aba4198a3339627431573120b2ee72bbba39a725f4009e638"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

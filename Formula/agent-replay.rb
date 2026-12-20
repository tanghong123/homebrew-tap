class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.688.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.688.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "e258d6a6c5203d90c2a05f989c6affa60dd25dcbcf14b7984a810be32cb519be"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.688.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "47d46beae1161ec6807beb9fe1db7c2f44457dd1dc47b6477ec470f4384b9143"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.688.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "01f6f66076783d15f2b028ae446a735b5074f12da003b7724590b2b95e9e19d7"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.688.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "23cdd4c698d16308d28863ed7406cf70722ecfb4d333110c6bc61b7e5831b01f"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

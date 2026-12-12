class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.649.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.649.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "cf3951190e83269eafddea0d9a9bdadb2fc20b8d03419d6ba707de1480b33786"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.649.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "d122ecddaafd02cf82ee5c5b8089223b5460c2f0455147640baab51e408a39f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.649.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "47accfa222784dd77bad641cef24584f24fbde24d5bedbd97dd5135293de503c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.649.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cf4dc001f9fed1b00d8eea3d58bcbe2c6160297488b598c0fe109e3f857906d2"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

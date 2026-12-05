class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.613.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.613.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "9c62d2bb456489a2538c1bc83084a3600efeef7a1693044b8efbcc8b11900510"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.613.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "e97c97e56a8f0f8812805ac51dda36cc3ad1d41b0b46827b00a4c17b369c9d80"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.613.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "12c25743d0900e5bb47e7140cbffce4db6a9905c32f0c97612001301eb8c1f79"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.613.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1337b51739ce0e5157eaba44efdb8ce26b0b830b336f6c5f95c6dfaa8f6134c6"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

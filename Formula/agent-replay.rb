class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.715.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.715.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "d810008f8ef4e47aee8554acfbd5c162e6c420a009152e021e946a448c594af9"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.715.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "aafe213af60702f0b46aec29be75ec00d6a75c7f5cf9870b9c0dfeff23fa9556"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.715.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cfd351fed3946e55c2c482d462bf0588f528983147c08bd33ad352fa28243c1a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.715.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "eeef275cb45a171a3cab70739d3a1494e41d5a6b881f888830516b049060007d"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

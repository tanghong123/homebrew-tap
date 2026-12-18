class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.677.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.677.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "34da1f6ec7e3096232d28e8e9598fe7e707f3857f52e6bf57a12a35316234efd"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.677.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "27be7984837c2b36e40e4b12e1fb0f73f939fc355e013833a3d8273c3c223366"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.677.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "27d614c330203b0b7f3816552bd827e77191384d95033b2af8d050ab086d1436"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.677.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bbdcfaa96006fbb0cd45c3f0e9f8d371bedfe36f137870ab015d0a0a67157418"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

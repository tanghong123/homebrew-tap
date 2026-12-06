class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.614.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.614.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "5d3315b3874ec777bbb06d1cf0c53d5ccacccfb421e802dab7e2ac7f7d5d8e90"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.614.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "9575f5f9cb31a6d6fea0e3740ce4f98f2f8c718eb6195b62d40419dc0190b62a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.614.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4256a38bfa15a9f689758428ea121a914a941d1700be88874a64f71c6bebbb71"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.614.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8c579c631e9433f54a18009753518f0242ad938da1965b59067144d2fbe70cbf"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end

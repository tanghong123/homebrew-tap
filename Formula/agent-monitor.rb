class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.696.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.696.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "637d0099093b497f4c916555940b1d3ea05a3a38b57c40b0352e5a3f2a1b9d83"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.696.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "2a880eea3d7eda465da70d64842e2ad7bf080866281910af0ad73b232b19a0e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.696.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f283c4e5dc5a870f8bbf5d0b62067a5b41545bcde20b4eaf88aaaa1b31eecde4"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.696.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "002fed7b66de7a40fa29dda1a01ba5db5826a7da23ed0d21c1dd99f026493d0a"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

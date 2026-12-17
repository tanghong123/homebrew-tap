class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.673.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.673.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "4384e25578d121afdad6d296487cbdb0a3a41cf44d57aa1556ba122f777818ce"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.673.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "5436bfda31f4e7cda17aa420a306b0b22655b6a7e99d7c0dedfe07921b7fa7f0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.673.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a056de9a319878ec5de0f3bfde0dd36b95ee90093ce448012fe2cc211529638b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.673.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "56dc89785952470a0aeee073f16e07ffc0e45f498a24481ccdab787047ea77e9"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

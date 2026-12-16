class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.666.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.666.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "06ec5e124f32f586558ae96fa5f9af551b0b00adc90defab2619702a48e3a1b5"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.666.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "ce33f82866c39d452b22235488375980433c202bd59317ae4714dc72c6ad889c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.666.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0731d353a8374a04e1007d8aa8b3957be9ef25f18214c49ea4f5d6a2c81f56a4"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.666.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6fc1ec60d5e4c4fbef04fc9d5f5b35c26e6d2dc89af4243d55ffb48c478e52c7"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

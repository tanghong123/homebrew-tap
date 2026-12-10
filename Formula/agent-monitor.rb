class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.638.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.638.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "403ff8eed7cba043ce81674adef7a6d36af37d9cc174539ff5455d42910e2fc0"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.638.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "eedc42adea0f36240f96cd31c60b0c877fb8901d029ecf4eac2954269936719a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.638.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e276d0cd1aa4b8ad54d462ac5b1279a704259390d1834cf9767b16212af2e7b3"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.638.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cc90c93cf692faf1722804dcab19989633e51dcd271750ada49b90e0af18b770"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

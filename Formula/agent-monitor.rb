class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.617.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.617.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "f71e36a55147e0b9e6e2c6254b244dfa3474fe5466657be35a62361eb7b0f3c1"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.617.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "a29063e97e7428148a0efdecf88ec3c21146df3b083c6d8e52f2976e306d440d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.617.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5c522adc345e9d309c8faeeee6ae6aab4cf1937f95480e5a42f8a83b3396dc20"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.617.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2f5c44e98271ed21c3ba62fc08a1f0e753172f35281132adb283a94afa0bbbbe"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

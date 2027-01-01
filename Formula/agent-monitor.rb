class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.742.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.742.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "288739e08dc376c477bb80ece16a48b763006614085d7c8a096590d68ec85eff"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.742.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "9f8fb6550a4c8c77623f2a8f70ff2e8d4bba378d63cc33b3851d3a2834089d1d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.742.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c397e1474c27a3657a89072c88ed03a2c477e87fae958933ed2c0ae19afb2b67"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.742.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3c458d6b2127e8c21ca91b8fbc052333bfdbd5d8a308bbcad6346f0d2da268cf"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

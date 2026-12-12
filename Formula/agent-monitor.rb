class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.649.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.649.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "f0189a276b36784001897a01878222b7902016f85b7a5dfb3bc6168b73c6af60"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.649.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "fbd7849075769809ce3108a99779b306b667c363497913b6b586e90f5a25d606"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.649.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e3d0de8d9a154e769b06775c184259d7d8d8a06e11e5bf6669ad3e001585bb26"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.649.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "811fdb16b2adf3e0af72af996bcb25f7c7b9c3c10b239adc8a319115cbad5d42"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

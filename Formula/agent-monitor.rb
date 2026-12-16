class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.667.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.667.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "29802ed5e4c8a795511d66a6b551f49988bd4a3500980d74755f1455f5ad074c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.667.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "e27a24d66d7d29fe30ff0b185e7c1ecee17051bc5e023360581805a375095a94"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.667.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e16179fa95647d9a4fa02ad7f64e93de5512e57f8fbced52b0359b96716caad5"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.667.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6d6aff91551c365b84a10c411f7109361e1b086c8aba6746643e810e64a64dc8"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

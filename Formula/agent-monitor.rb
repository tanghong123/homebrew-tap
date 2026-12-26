class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.714.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.714.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "615d527e032c0d0eb63d5012e6152d92096f9156ada6f398a28bc16b7d73c2e5"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.714.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "bb4d728488b8f32336bd9faef4e13b953fe10b79e0e65f8fbb1c2584b10ac7ab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.714.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "69eb0c37e0022c850fda86ad8b5eafa3d4eab7f532a6824bdbce2bd9059feb46"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.714.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f1ee5949a13bcf91ea8d221663835da57b148148b4f0bb30077a1e14a162d80e"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

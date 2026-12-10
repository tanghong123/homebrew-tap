class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.639.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.639.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "7f5a075d41a907c01ef08b8a3d23f49b2e1f4e6a064d543a6ff4f204cd913bde"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.639.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "7fb1cb2312218396f91ffacaa791c9209ff17cc0006a861ffac013bdbb98d05d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.639.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4800b25c607810c6f77cfb7c44158d3598d046068e408fd63a949500594f5fce"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.639.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "42b295376e495788a383724ea121ca9e6a0651cefd251ba2ed110612e967a040"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

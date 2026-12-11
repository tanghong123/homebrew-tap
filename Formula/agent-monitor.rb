class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.646.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.646.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "eaf03ed82e10c52f5cf6865a2f3e9ddfa4300e72c97796b220bd5369894e7b31"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.646.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "6d420595d011df5edf4478b279e8684d8dffc71410ed48938f3fda306e84d83f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.646.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "85d7d9f04f4b1a92b6c053422c1732fe0d1e762733c3eff928cb3e0c41977c64"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.646.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bd2561e000a9412aabab2f27df55edd0e6040a6b17d57bf60c67234f4db46631"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

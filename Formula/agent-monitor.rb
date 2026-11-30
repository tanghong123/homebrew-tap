class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.587.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.587.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "8ae81e3883b480e039f7daab18ba8ce7aa951e6c1d1463ffa35b07d105aa77d2"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.587.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "bf4f26e08bb1ba97e4c5e0a41c38be016fd94b6aa2bea2f07b93b9467366d7fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.587.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d2dc611f65e34fda905ff460c144329ef63f42b5d06bc82bb396447aa73ba8db"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.587.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "428ca6b8b4e458a4c8df3df4950a33322081e3f3f2e3adb702c58d3d91fd268e"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

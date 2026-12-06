class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.616.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.616.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "3555e4db2b3695e0e4335fc0bf40bef2671cafd4e27ae9efb27bd0564b49e13d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.616.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "b1b79c51d8283599b194cf2174d750a063ccfb9db67437767512a21dbe448701"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.616.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "41891e69ae1e9668f4a9e91f25bc00be2319abc504806736b79358692d521580"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.616.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b32d54b028f0ac0208f60860c834d5375c9a22a18e7ce2e126c7b4f26fcc8457"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.613.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.613.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "0299d1f2505ca910f4c9d0dff25aee74b1e033962223ecb12f6c6db382a314e9"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.613.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "faf5d5811dda357ae3a26d9ec345a8288dd879476f8c479856dde53c0d9f2770"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.613.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ec482c7beba65dfb2b36219dfb575cf3a3bc308241d003dfb16a0e4fe4c127ba"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.613.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e0f8114bab44cd73f194c28fa05fc75c1d7c9ff461941e25d1afe753ef5aaef8"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

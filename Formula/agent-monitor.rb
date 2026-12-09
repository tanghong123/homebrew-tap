class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.632.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.632.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "4fecfb66cc53811e8e38d165f74c47aefa428d780bd5bda5df80818e822fcc51"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.632.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "f710017873e0169ef9b30e616334b4486f5f6f8904cb3347c558a08e3f8b79ee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.632.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f696a7012124a276abc18114a493602b93ef19f68a6bf088bf93bb68152cdee4"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.632.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "456f4dcc319feb68f9167962c8ec75022129154bf218a4bb76d3c8d90fa5b88e"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

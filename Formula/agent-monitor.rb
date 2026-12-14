class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.660.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.660.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "b55f83717c69dee9a0ca0d2cc122e9d8b70537bced14f020eea87a5db644e282"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.660.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "a5ba483968d0262e50b9b5624d940c677b6b37f2fd2c985e576972d3bf776973"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.660.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2376447a8ed71b09dc7da27074ce959d978244e55fdbab4473998258f9d6776b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.660.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "46479054edf69728911be7d4c0578456e36be4010f9a932955086003ab4e2e79"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

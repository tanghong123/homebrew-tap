class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.693.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.693.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "e56ae239c337244b94b99757da137fd6c62906d73d262e68c336869e6dbe630e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.693.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "709c6e68734cb5932a68b30e70e80d530eb00fa9b692b684ace4c95005c0ed5d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.693.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3e0877b9fd67507a51604e173e5f0e33e3d5f2f620bc215b218b7da0e1ab3ae4"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.693.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0ca80acae9466b13fce09864d2cb757ebaf3b8b2ce3cc5d5d173473b2e648ccf"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.606.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.606.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "8b37bde338cbe5c6945fc2c67b9e4c1b7524ed8b4a382de4fb80334c72891550"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.606.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "d578645038c62331285a3bdbe50feadeb7aeba4dffaf92b48947e95dbb387efd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.606.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ed8ba7cce05aa65b2b75233f1828aa567c797526526c455cfecd5d4b3ec26563"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.606.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b3bfcfa6ae1ec7b490b9fa9ece30edaf4ba8809764717a2c42c62c745b3bd06c"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

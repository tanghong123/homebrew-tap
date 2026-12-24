class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.705.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.705.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "b379f353ebea4ec6e3fbe6ee8fbb407b8df8661c1d093fa0d0feda9e1c6fdc6c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.705.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "39c0d3a155b2d8249f7cb2f3912be0369e085972e468652ee276da8ebe2cec1f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.705.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cc1e24b8809e0185311a87c307f39dcc8f0b1d798ad6d50a0d0490346d0794fd"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.705.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b3dc5ed6966f13fb0370f8194dc3d9421666d360efe3234930de7570b9219b31"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

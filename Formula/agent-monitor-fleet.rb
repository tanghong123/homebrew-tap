class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.660.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.660.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "fc132e3a810856f3ebda8bc5fee4486cea425a76fa9aaf4b2c67863ab440879c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.660.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "836bc033cc7686217b506f2abf8d822518ebbfa353569dbeadf07758a57a44c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.660.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "96739423923d79a8ee36faa16fff4fa0c39a2ce9db7dec54f23ce4596ed9e201"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.660.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "be81bc46b0167a07f2e32db38c199bec7c655fc91c3580533c164a3e8484bd46"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.708.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.708.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "802833364c30d326065a7e6ead60b2a2493b1d53720baa459a4822ae786287ae"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.708.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "1d313eb8c0e9281b9f9806ff2078be482ab6652a72b7fc6bc071c0eaf46f0d4a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.708.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f741117f49072000c3b5b1fc6589f3cf78cde115d712533ef661232b20bbd209"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.708.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bd03da0f02d1485c5879c77337446dd4a92abe5bf6ca02b96bfc5a72adec9052"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

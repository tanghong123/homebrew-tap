class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.726.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.726.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "d9517acaaf419d43365ff49795aa843ebc2ba2d3e6d7d9bd27bd9c18fd12f870"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.726.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "d36a73fb3a48591ad5b25c839f48320c12be8de0d76f29009c29a974ccce6326"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.726.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3f07ee6eee2c5668996b62d190722ca80ab496f226ba2374a35f63bbd8472d33"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.726.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e09c605f2c46b0b3dac47c75ac5ffb0fb63971548694ca7fae3414a0dc30cf92"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

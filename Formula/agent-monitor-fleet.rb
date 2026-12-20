class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.688.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.688.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "f47dd6b73f3d8a41e43b8a85aff698088b22894e9215059617756f82461423e6"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.688.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "e1631f9eab3438f84526f4e70de35594a3d9cad6b9cd3176f0ef4454fcaf7531"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.688.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f6ab53fe56c2a1f170ffb12bc3656a7a4f4bdbb42fdbf0bafcb43c62d18b8b44"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.688.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f37c8188cf3d1c8b907919421cbf33fac7bc6872358bf29abcde7a5a42ab30fb"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

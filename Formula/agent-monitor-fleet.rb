class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.657.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.657.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "c7f404dd70176cc18bcd300010e9d72e2c7c39024b89d2de63fba15a3dcae86f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.657.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "f0ab4906de0fc9996d302eace23336538632d2f9dd5c3f87d478680b360b1034"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.657.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "da3bf18cf82ec6209a5dcbac08dbab7e6c71f7866263877f5b058d0a578c2d95"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.657.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f30eca675289e17722dc113d91c6562319931a918f587d490c325463dd056b91"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.684.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.684.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "0b402dcb5464e8aa1e784604fb047f247e85e01d90c6b4d6f589370b2a700a98"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.684.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "0933cba4342bbb24dafcdf02a03b68eb7593b74b60ea60dae85da33c4a105b8a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.684.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "344601d7c9f3a1bd738bf331525404582e0ca1ad70f28c52cfbad4b41ef4aba1"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.684.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "197629ddd24e48468ab9e5b25dc03c006705129793ed8a8671ac970f1f0238e4"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

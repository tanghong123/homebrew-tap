class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.724.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.724.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "d344ba722f6679127e724410635ff065a0e60277a6db0ba73c7ad01c07810713"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.724.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "5a1de0f4cd15f71a404945c05a3941d144baba8886c5d28408880db1718d875f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.724.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6d7a290995d439186c108eace05737ce8a62c5ca9146c319be8f9d56f984cde3"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.724.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "68315264a9353956804f379944e47a509f7a1446a645ea9d316fdf2f65077a65"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

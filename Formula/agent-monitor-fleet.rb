class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.735.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.735.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "d879d313c6ea5c9398da91e5118c76d51916773e6101a8b151bc8f8ce6b5b78a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.735.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "2184e91f02173edc8f6b981f448a9e89aa3541ab61af252b990455418afcedf0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.735.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9df30df7b3b7756161eadab2b3d4cdd62d962ed2edd300f43d207dc2f1942292"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.735.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "baa05e9ebb302373e16fe6db45571677376d8df4d62942d8277f53b370f7995f"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

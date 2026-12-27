class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.716.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.716.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "261de340e487471a8e414d961b103a8c43575339bcd999cb33fd013241b68809"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.716.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "8a8d4d52e5e03e15e7f3c92be5688b5e15e17f01d1d97eaaaeaaa41552153c9c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.716.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2a8eadc7efdc555d296a2944d31a5001236031c640cfc98290adf16b28be40cd"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.716.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6ab9be453247d3ada5c2c3a7a51f2812a0ff0a594a58b9a78eaf0fc2ecc31f25"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

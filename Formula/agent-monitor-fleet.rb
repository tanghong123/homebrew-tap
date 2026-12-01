class AgentMonitorFleet < Formula
  desc "Several machines' agent-monitor pages behind one loopback page"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.591.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.591.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "04eefe15280b77d08b9845db8860397c944839f19e5b8484123faba5cc6afe87"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.591.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "78f23a65ad82f82ca5a84c6d8ccb5632304c8e7acbfefa1d76d8d2c1a17a33f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.591.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "59080b7f27bc44a94609b678d8c1523df2a568ff5f3aae2bf21e2d13b20af7a8"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.591.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "74d8bc9373943bd4356f08e1c6efe9b252cd571546ea113ab950c9ad06ce23f8"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

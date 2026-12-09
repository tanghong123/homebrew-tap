class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.633.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.633.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "c310eb61b2ef78717cf54b05be0b7eb32743388f8e2045218a5edaeef59b78ff"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.633.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "f979e592a7a5e7fcd8adea9d83513c170cfa4304066b7eef8f20c7305102d445"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.633.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d66459245df9a89bd1f386d64317cac50f726712127bf315b62ba05e68ab4829"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.633.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "93a30f6aebef85895332b9e9a4f0be89caae47fc280751e147eb4ddbe459ebb2"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

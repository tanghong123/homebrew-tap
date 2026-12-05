class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.612.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.612.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "cec2016c8cb88c4217127959f9790c064872653a676c40e4a1965ea93426a7ca"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.612.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "72579cb608405b1c98714e030e337560d41577e9bedddf77571ac838d652c902"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.612.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5179e825b7e78522d9b4e9aed94ae79e7757032d7f86b30741bc39b9e282426b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.612.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5afad425cdc827f564f8d4a7c6bf519a93e5cc289bfeb2144cfcc4896b7f88c3"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.655.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.655.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "8b4d6a4246fd64c9a5a3ae87c792b8cbbde7f3c798665f77f6298b32259fe428"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.655.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "b20f05a2fdf23ac991b561262c81d4ed8cf842f680375b6996dd661bc03de291"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.655.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "97b256ba4f4fb71760f0653c91d4375dc0761e2f56223bd70ea594ccd4514440"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.655.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e78d5885a7c00118911a392bd4d0de3c9ecc6257448ecd79d589e0a6a5b15cbe"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

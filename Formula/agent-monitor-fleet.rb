class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.668.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.668.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "d9d8eabec5ab225e64bfe3eb4212a51a0aaa58c76369513ffb1eaf16d87df044"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.668.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "13c3fec8a0e74e70fa17059814afdc8772b61a499c9ca03c54b7cd0ddc29e60e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.668.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3011e992db2649bfd393bddd9ce8624e1f5a6a87fbe2d4b0eccf98ca0397a06b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.668.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4accc0f8fd99db70ef166435f8210fba4fcd7bd4c0228b27e0b5a37497402ccd"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.669.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.669.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "7070504a8aa9fbcdf4d66f435ac7b481a6920d664281814fa63efafabd3a2953"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.669.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "555369a96abd4fe1de28ae4e27634be95f3ecb79a23a6e3bbf5d268f0c5103a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.669.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3340947b6f6d17a18840f2cbff26f6171851137f1a11528c19d9f2aee62c277f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.669.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8d35b5bfbd893358a282de9da4b8abd3ac2a88d1cb607f27eae28fa2827aa688"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

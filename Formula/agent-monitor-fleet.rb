class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.677.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.677.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "ab06b7fea126b5e6e96f3e44bee6f1c2990e1a51f1b2c2d94443c83db47c7462"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.677.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "a1b443a673a19e435e72a506c7c002aa8eebcfa1ccd6ac4ef27ea693578bf557"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.677.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c2c69d81167690780bc05c3b958bf920083eb0c61645be4f17c969fe4aab8bf0"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.677.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4dd6c34c3f8863e4e6203be9852ed2772aa37880e62b312cd6ce9a0a5b049d15"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

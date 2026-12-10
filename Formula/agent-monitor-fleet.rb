class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.642.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.642.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "92010d172da249e1cad9df73fb9f1fb28ed33e142b0047efa4c58fae455bc6f7"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.642.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "a56b64365e5b0d334e1c08d7b0ed7af2baf857609664b762be084c6e58ed5f21"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.642.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c8f863d8d6443421dbd1f50f78318bf2195b5489dc82a1e69aad5861014d9e5e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.642.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "eb35fe012ba95602b177dd1e6cc7553b34fbad45162d39eb5b5f3342ced9a9f1"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

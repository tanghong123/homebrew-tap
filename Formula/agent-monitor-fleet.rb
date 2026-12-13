class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.656.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.656.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "62c8de39bfa870c8404b31d2793d4a603e1264abfe1f25e080a56f88554806d9"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.656.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "0ee040c3cb63097be11e639424106ad43d0de1921eb375e3df101e8a2ecd7395"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.656.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "94e54504c211c47aaa8539e22e6b099ef8a411a0bba1e6424ab55649cc927eb3"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.656.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "11b43e3faf9167ac48cd2370c2ab83d72497881795c89a4ead98ee4e115b6ea3"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

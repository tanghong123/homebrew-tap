class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.690.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.690.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "1e40c3bd93dd76cc7964fc78b60762ecd8ae9ff1e003d53d44af598bfbed8341"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.690.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "6a7a85229fa155061db83b8c5793f3abd543474fc6a87f6f01d537ae2d3a1e1b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.690.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cc5003ef6867eb792fa9bd8a22f8294410939259d34626aa20703bcbaa6702be"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.690.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a38b53630f1215ed6146879f38b99f1e174334c08e572834dbbe7c9c59ddcc22"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

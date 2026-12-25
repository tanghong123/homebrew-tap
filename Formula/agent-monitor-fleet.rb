class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.711.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.711.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "2400fe10a1f7ce5d1e9d46bff60c211d4311f47507be3eddf5cae2898d70e314"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.711.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "04498515b21eef1e22203baa8b603ff89e0c41ffbdf3ea1d81673ae2184baf0e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.711.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "743e4ffcf3787a8646687c2c5ff1cbac7bf7836ad0d6b97d1674a16915018a84"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.711.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b64a45cb185770082571df2055ec75e35f4e6e8b37e65b489297dd779aa8ca30"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

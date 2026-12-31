class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.737.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.737.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "fbd04023ae92813579055431be4c73aefc6a5a9f90970cc8cf7eca9395f55097"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.737.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "ed8b4c1bd056128b7e572cd1e19f0f169b3341d6944c37520e5ae14da8d581a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.737.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0b40392a8387b9c6a44e6a833197462ed536e1ac9f20f5598f0239b72a0d4985"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.737.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "794b639eaac79f83e247ff419a83882e5504daf8173a439053926a4872cb8151"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

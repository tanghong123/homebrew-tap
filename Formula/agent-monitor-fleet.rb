class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.709.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.709.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "fa2abf060f8e7a32075da823f5cb7c1d7d609915dd688496b8275d0a0a2346b8"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.709.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "e4294721e10416b735a091a90afd602695b657ed1caf3eb0e948eefebd17d93e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.709.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0a44b9a1858589c8fa7d1cc901a395f955ea56b6e399183187eb2510569ae74e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.709.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "85bc18d7b610a4f0b07274d88081585d2bb5f43e964233d4e48db4cc7a6cc650"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

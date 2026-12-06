class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.614.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.614.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "fe817cec50df9735825003e4cbb10102b5113f1e8f17af7eb62c3f2b64a60d6e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.614.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "0d80df4dbbbc2937b7137673145dd9203c735326cc52001f1ec4e1b2b6f9b6c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.614.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2d4f8a9dd233ea4ea2791234b3b1a3f1c2f502ff15e930fce6888d74967f856c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.614.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "480e90ff886076e3188d57d2cfd3e9e8d3eb105e074f08ffaf1a0a8b4619fcf3"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

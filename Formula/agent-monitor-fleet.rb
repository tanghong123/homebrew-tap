class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.678.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.678.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "4e4f7160dc53960fb88fec5b9a4086d61b7c00779a33fa96a405279b8412a012"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.678.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "baf30503705bc3e8aca31fc8d3052f94d1ca6090d15b35262d066a7a534eb777"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.678.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d3cf4f21c5f49961d1c2662ad84a0fc356f4b1030f1340ae390210b931e3235e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.678.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "45cb824a52bbad8f8faf7e523932da771700bc8b379086d62e9dec2d1ed3e04e"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

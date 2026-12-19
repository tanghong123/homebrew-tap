class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.683.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.683.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "bac932a855824392130f2606de736d9df54bb4622955a4f4c0523887aa3c8ed5"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.683.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "cd0dcb9e0a24285f9213c264bd8ee72168622a8381ac39200656b6b2ed4ad489"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.683.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6a195297fb5492f2812cfb79605542af17a54076e7490e480d00e94c00cbdef5"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.683.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fa32f8b243628f24be6c8a439287d0b504db08f446ef240788d2a4dc8c940956"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

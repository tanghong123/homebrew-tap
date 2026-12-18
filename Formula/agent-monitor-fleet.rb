class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.676.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.676.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "b00b867d1810614a751222e94f54e455efe04e0051be1e261941b9ed006e9c03"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.676.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "6ec812b74866e437c3440c99eab3dc590e73c918498b7d8e29d4183c09c62a09"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.676.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b709685258f63792cc63d669c3031271fd6e8946995546adfbd5593681328797"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.676.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "11f7bbcf706c6dab063ad2be72971ee889e3ebb7341b59822b222093f87f27e5"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

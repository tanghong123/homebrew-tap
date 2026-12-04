class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.607.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.607.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "29ca3c91d6558056aa053647ace5bea6bdb30aac090293bafcc717ffbba10f42"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.607.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "6252c6c1a527e2cca57b6e6de0a38b1379af5444c5baee48b0dcfcfcf7820e5c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.607.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "00785709695c1cdce2f9ca768c3b784eac762e6277e4932a6aa416436e5cd403"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.607.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "828b4560c004e49ad1767d3e49b8af02aa9352c55611a35a398014f5562df73f"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

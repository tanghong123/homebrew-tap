class AgentMonitorFleet < Formula
  desc "Several machines' agent-monitor pages behind one loopback page"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.584.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.584.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "434f04e516fd97be9bb41d5faf9c914195184e919a4b3415a2031952ca0de029"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.584.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "f7490df816a9b7959f4d0bfe932cbdc86f72edc0232e7f57bf5c666bc5b79702"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.584.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "094ea23d8d004567456122e5772edd39554729ac8a83f64297f3bbe913d133f8"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.584.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "56b5f892b29bf16b6d80d1d84038b1883319eb2ef62f5de474027113ef3c72c1"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

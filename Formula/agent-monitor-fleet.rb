class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.674.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.674.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "2d8685a585ea5bf497635d10a64b42107f8b9957d1af9686f775a7fb950c1a5c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.674.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "3e27fa7135a96501108b45db02dd8a791794aad2d58ad56cc11f3c30f5ff4bdc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.674.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bfe970d17bd1bfab1f00e4a366df1c3fa0ebb9a9544cbf0cdf73623bd38dceb6"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.674.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "836bdf6983f02590ca57484884b173ed8a5b3007722e84a67d1be30ad8627dfd"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

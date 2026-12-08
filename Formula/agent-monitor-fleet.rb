class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.627.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.627.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "4aeb9b60d62c80de05cd720bccb218ba23375db7706ada21fa877db7654a71ff"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.627.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "37baf239286f9eb9bcaadb21897d49ad1921716beb7af42ad3691c35b95bd906"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.627.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "398ff4a94c24524420369582fb6fc52cd7ab93f5562816eb0e44073c1617b754"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.627.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b85ef099b4081786d06775a228608f4da319807c9f6a60bde81c6e715c1fbb79"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

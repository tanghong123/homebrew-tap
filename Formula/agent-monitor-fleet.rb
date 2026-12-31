class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.739.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.739.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "457f834eeafe56b72feab899aab24a47d867d3d221c338da463d1af6332c534a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.739.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "026fa02d8fe2850e1f8f592b355bda2f1f1d76e86ba25a514469ed65ec1d1293"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.739.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a81decb7f28341612ccb4ebc8110dc4e9e711125126bc1840b99dd16834f3409"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.739.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "450489740998d6fce22e30f1e107b0d341ed2087853247cfc5018a466f996f41"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

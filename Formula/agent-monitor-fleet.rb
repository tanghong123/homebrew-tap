class AgentMonitorFleet < Formula
  desc "Several machines' agent-monitor pages behind one loopback page"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.602.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.602.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "6202edf14c491091d7c6f2d4f3482e3b7fdc690dbb96c160b25f64eb6eca4e00"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.602.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "b0690618f6be69b45fc5be17cc85c53a7e1b0350a1d7404f3fcf01f74f93de07"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.602.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "949b1ad55d7d3ec1116f89931d5d0ce288b6d9fa9855553f4845daf182675960"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.602.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "23a13d5df12afba7cd6c9c2539d41662a9f6ed99b638141d79cefce29760451a"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

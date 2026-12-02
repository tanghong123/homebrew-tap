class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.597.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.597.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "201ca8d3d02757f25fd32519a035d39f96e0c8967f3ac72ff66686b35b79f428"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.597.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "09cc44a1f2fa360a1be013d27591ecdb09e3d5902fe0aec05dbdbcd69613293a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.597.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "23f53c4c939eded9465514508308901d8b8850b034bc36ac82bb8ea7bc8e6632"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.597.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "27ed36d544653dc079faaa0a4d677a9c5dd61cddf7f8673b160363e8c80245d4"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

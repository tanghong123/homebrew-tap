class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.732.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.732.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "42aa24aaf6012b5028c3c66ebefcea07f035dd1098530d871bb64f2899921687"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.732.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "b144c8ae6271b9aa42afe451f68763c586d7fc7990acd865c1f5a3fea300a03c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.732.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d8a85a49b20df8078f56913af3f28841d0ac1948b7aeb1cfb1504135f5b4cd6e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.732.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9c233bbee904691b85156c17bdb13cca83891586ea16d183984880b036d7ce5e"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

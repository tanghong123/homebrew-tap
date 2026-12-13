class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.657.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.657.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "2749782f98ff56ecdbf6a8b4918bd3c1dffa39c4e13c8d2c75190bc3122c1d65"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.657.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "2bbb89e57bf404ac9f078d67213ee06e82defa294d8096598cae6113113cc532"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.657.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c57b9d89fac28202a620ab7a66d0cfc7baae2390e9f2e0af40328b1268777888"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.657.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a1566ba900755278a8be16528a0aef2a3067d021206926e86e592ebdf8949b49"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

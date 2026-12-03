class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.602.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.602.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "c2805293286315ea3e39cba404ea6dae2d8ab7a11987904c00ce66389720fdb1"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.602.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "79a11eb42cc58537bd58a0e5089da714b7fa7620fa444339fa9dacf4d787ce43"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.602.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d41c2090004c5811fa5f857359defec9fa157da89e11eecca6274edff1780321"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.602.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "09da989578c1eface3e41d19d0b653e6cbf2e59f8e1c2ad3c0d58bcaba5a09d8"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

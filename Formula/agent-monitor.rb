class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.674.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.674.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "9a436dd987711f3df74d1052f04844274786610ca41d6eb1fcc3f1b69809633f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.674.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "9cafcdf4d61ac917fcf1f94deebda2c7b5b0d757d800b9ec679a363e193b03f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.674.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1707d1589400eb85c5be5b1ef12480e7ac969d2556f615a45d198613e2600c62"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.674.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0ec710c2dd41e22bf7688c29b2452c650c2d181273abf35e00fec3aa6154542a"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

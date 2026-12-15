class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.665.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.665.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "529f371eb6e7e8745a81572e873c38c686213fa089ed33580e787aee936e2d89"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.665.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "714d0ec854d8af78307118e10460a03827026117649809f940e5a09f54d5ac5b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.665.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "32ea07c74945974d16d4cda5802f2d26124d7918cda29fafe25242d312b5d6c7"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.665.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c91d84a9cfa597637f939c05387751d8451138763fdafdd5f8178c68f440a73b"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

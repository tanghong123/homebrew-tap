class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.661.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.661.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "b5d5e4ae0693df28075040def8b61806d4b2eb78c42a19b37d4389874d140885"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.661.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "ca21e578640ed5e56a3fd2f13d1e9baa39c62e31f5637c91480d5e93ba053b8a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.661.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5316b5459603ac8194d07da8496aba17ee39b4479aaef0cab4ce92df0a285178"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.661.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f2d1fbcf1bec64666b0dbe7b9c26f2ad9781c99b86115a727ab3c660a34fb14d"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.691.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.691.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "926c3744c254617ad2e9cb5bb8292707e28db780ac2e88a8aa2407b8ff86ef13"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.691.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "ce7e0d0ff3474bb0f2d0ad6ba99873a5adc22ddcf56683dbef99bb52dc38421f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.691.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5e332cc04e80456ed8e52fda212b6a4b893db4a2fd9cdc10c373d9ce4d42e365"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.691.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a3ae1efd7d74c468b6485ac6eec536d840a91a87c271c325fadc7ce76bb20b61"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

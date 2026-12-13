class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.654.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.654.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "e08f6e9cb7c170debfc6cebb2af7e8bb8adf4675145daea326c311aeb30a2c5c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.654.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "b06687a799edaef8cf3a52d39a628989efd076b488e860aa1f68fe9af3897e2d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.654.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bd694791afc79adc3d9debbd410305301716d5ab191cb17a8ccd4ca98db27c93"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.654.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d8c35d5fe805dc5e256223068f34c5c06449885213e53d143a54bee4268a38ed"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

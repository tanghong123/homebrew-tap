class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.707.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.707.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "c6d2fa6241dd33416c61d71fd40ffd479d8605f974c7e431802a1c0205673257"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.707.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "f8f3d908e33cd816a072fe457a83b8b0947f94d62fb9318b4c504b3e21e66cee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.707.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9b1cd76beca35cca77e5b1f171a3862f82faa11867e016ee4b134f8aaad3444c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.707.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1f407bdea0ffa99c4b63db337c588f562e229ec12da3b1ae9fbd931e300dc6e2"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

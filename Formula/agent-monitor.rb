class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.675.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.675.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "5660b081589382bb11a5dda9babd36a904b0cc497b015a01ca4e4599532f985b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.675.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "b6fed6d6b1e26f866fb62f6c084a86bbcd2774294a205345d86264c49040f271"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.675.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b04ff08f3a6567fc06164b66ceace286d0f86247d77a81739894d3fd1e03818a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.675.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "561b6ba26adecc2ad68ae04f701d7f9b2b20e78c4c734df4c51ded6e678ed532"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

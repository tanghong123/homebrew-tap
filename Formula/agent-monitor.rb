class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.716.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.716.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "24335b57601683e0c397e60440354efae5d176abadf5186904d8f1c838e2ea09"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.716.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "25ddaf370d1ee4d696d1dd7aaae0774e1001d80cc8d790dbc3c42bf7383000f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.716.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "af044f5bd540cb6b51ddea7917572845cb27bd268f8fefb5180a50a24c224c3e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.716.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "11176337f3399c73854f1a2c06daf1b217db58f3c6100a3032805e86962c68a6"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

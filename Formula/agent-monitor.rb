class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.655.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.655.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "466dee92177c21267a23721b9146066d1ce0d6284453fbb9ca43eebf05246060"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.655.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "6c561bb6d4f382b15c2450e231fcba0ba6aa9e0a974ee45013841936774d2661"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.655.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5ccccb2b3c2f43dae732ab742ba3ca083b73c13eb92f31adf926c92a34f4ecea"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.655.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b5b92bf404dede11ac3761af0ae6273e0f1816731d71137af14a3652c09a3a65"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

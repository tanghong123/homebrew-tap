class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.641.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.641.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "c2b72ca61a461f41c58a8420dd906af0f171f51ebf403d45a4a42d632d8e2bf1"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.641.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "b7b7aeee2016482d2155ab036acc37de400869f338d2286089114950ee5ca975"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.641.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b41005b7c8dfcd7b907aef828c01afded1ebc5eb37510519df4168fda0e92bce"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.641.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4a32442712b28d40c37bbc97799e11f5517932feef6a11b1b47989dd972ca931"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.708.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.708.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "fa40c50908a252ef5642c7a5089885e6d5584685d88c5c505330ce8b341200ca"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.708.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "93c90ad3168397911955dc6de13cc62f118837a8d3895150bb54478e72e78e02"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.708.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4223023eb9645e82978788ca5a0fa0ed6ddc0a6536bd79d8759ff0ae745ccb2f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.708.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "40d19c39f10c59946821f7c6862a23a3ce1cbaaf4b60c881faaddd26cd3fd839"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.664.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.664.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "d92ddb4ffd845b51267a7a895f5eead03b54852fb8e6a2b7fbc1e19d5796e448"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.664.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "fa464873a9caae173d02e2e3ed18525e7ddce4c181f547dc76a3d12a085ca961"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.664.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "89a0c0d595fd71ca2031d836a7f23af620bcef5c5119ba31a63c754159d73a49"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.664.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "007be4bd7d1736e66c52947bab4783eb81fb078f750423b99b143a36b8ccf9fd"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

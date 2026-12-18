class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.679.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.679.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "b9952f0417874cf82da0aa3ba00ed88893294f9b5f90fb78c790a40bcf02bd7d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.679.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "f760fd8aee87023bb73525b3fb56593aecd13f07a02fd062375ff3ff5863b79c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.679.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ccee8a63ae9c0587194a65bd86604fbfb7138dac4010cffa8b95b80d2b6a3c3d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.679.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c6ee89dd5c7eb6ecc7043b5709e2d8fdf0584244e74e293c48be8a919811c537"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

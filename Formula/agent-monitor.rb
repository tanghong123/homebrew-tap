class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.690.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.690.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "c7cbcd47f5e919ca47575d803c9a17863146e8f94a9e25abdef5f06efdda8978"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.690.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "c864fac401b4dfe872931c37c93e0b88420f3a3724fff231227049d95c64cda8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.690.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2e81eb0a5ca89a3094e5c2053f139ede5701492af0771b23601b676bf1869ad7"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.690.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2ce796933e6735e803f6359e631034a89861f91193e960ed7bf26e2fef9627ab"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

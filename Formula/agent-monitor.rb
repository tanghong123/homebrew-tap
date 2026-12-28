class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.720.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.720.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "8234f1cba5a465fa2b0687bb1c8804f6a47f069cadbbd8fddb935c3a6a0acb78"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.720.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "5b776c3cd17efe04334529f284562ca505c85f126bcf6ea9091e09cbb6f147ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.720.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b150c843c42cf304053879498f9aab6fd3e124721130643a600594eaed25a0a4"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.720.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "af517ad3eb2b9578f0b48b69e4e0325e3daaa1b2c8dd2b32487a395123718b4e"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

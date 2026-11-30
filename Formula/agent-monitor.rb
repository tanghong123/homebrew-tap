class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.589.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.589.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "775f97f5bbe597ae92f04f404517cb84b672aa8424d5cbcc26411cf0ed39e479"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.589.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "19a48ef03028c8932649fd39bc6b6a38ac5283c9d5212cbb90dbadddb8a68ad3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.589.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f58f2fb54ed6b2735ea533bd0d0af56d6cac9f77e571fdddd92a43dec7c2a5ca"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.589.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1f823fccf91913b33ee8e450b7c50f798bb0cebc77d9e02e15d7dd309f29194a"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

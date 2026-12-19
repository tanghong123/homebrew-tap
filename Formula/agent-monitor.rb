class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.682.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.682.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "5d9ee2a4bea3e98a59d242a578270e564874d7f8e203ab9513baa064d953c455"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.682.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "5cbc947b3e4f95b48575bc11031e0e5c2cbb1e3d7bece59bd9db48d25f77d2e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.682.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "afa51cadbeafe2ce3f13cbb707b62a90b0cba80c0541ab53b37495ac07dd7748"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.682.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f1d020ac6c6ecf617c91761c7798bbc07fb4e87b1291415f7d1026ff6c823d80"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.730.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.730.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "c98a8fcfd77eb244353281c3a8dd283270c0e56e70932174402849069c2eb56e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.730.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "8aa932a14a2aa4e7a55fc12ab8ad79f43b8930de7ce95aca87953940bd301555"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.730.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a1ddc92769e2ab38d112bc7e5ea3b4facfe1eba99e0f8fe5a07a05cff4bbf84c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.730.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "90ba7d316a3b14645399db817367f056f0640dac3d9d6def19e399f70e3bbf4b"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

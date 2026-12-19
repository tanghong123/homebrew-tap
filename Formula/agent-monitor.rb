class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.687.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.687.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "2da7a393dc16b289e09dac4e022e3e9791c00e6bddd42cced1e80fb19d1ea03d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.687.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "9f5d06512070c18bc1968a1267045b54fa4ad9cad1eb81a925bf21a4b5308026"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.687.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ca4f9b6395407bc130c1373d2cc9fbf65e698c63db0fbafe78f4662ecc72cd2f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.687.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "279748fb59dcbaec8de9e83f8f7f993d38c93078145f6e9217f9ed51247650d5"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

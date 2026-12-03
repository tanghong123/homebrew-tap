class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.604.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.604.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "abdc65f83b75f8244343243a6085952f5fa6476fe84364e4a965ab5d18a76eb6"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.604.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "22ae2bbe9e5141c02f781aad6b810a352f80ca1415cd2024054d302f3071bb8c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.604.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f4e9d596e2b559b824f5d946e170ab3171fdf5ff3800fd9d6cfc1fd354d7b596"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.604.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "17e90273d3c492cfb751bcb80eb5ef4c8e1249065282b25e4c8b49c2a28f84e4"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

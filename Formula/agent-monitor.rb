class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.700.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.700.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "640e04c7d3a64bff527d011c6667214153f08d23bea13ac3ff17b343aacd3bf7"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.700.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "680fcedbe5884d9d0f08b0452a3eb055d3e7f73ca7703c21224efa0305170d94"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.700.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "79e19872033fd15cb6ad17636c019170777876bd6fe17e66d42008200d672388"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.700.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f8d31d75b2629482839f16e9154cecf04fa1fd9a631d7a9f6e3990b17d49e0aa"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

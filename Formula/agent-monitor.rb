class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.588.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.588.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "e437c58a3a33363cfd4a92e9dfcec971a91c14a312d7428d369ccafe4d142c5a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.588.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "9a8996402190373a7cc7d8ad664eb1951b8f59306a70f959283b5174a5a4804c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.588.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "aace12247d0880aedb4423e8dbf69336fa0f272e5c1bc44fc27e36f9d39bf65c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.588.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ad2585d78f4874ff7b0ae1e4de49988b2e17d37ac85e37c3bb34557424d8771c"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

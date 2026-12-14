class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.659.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.659.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "c794006aa7474cf999d7f89abe5b7d4598ad47703a46fd5111cb94ed39180240"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.659.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "fdfc6ce00a8d9087aa9ef656dddbfc83bf3cec5fd9fcffddf84f62d474ff06f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.659.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9018ef5940bf127b117c83fc37dc7821e267596eed377c57db2c24c6dc41dca2"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.659.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "75fd971415fbdfaad52375db86f67755aa580f45e751995135e87bb6a80736e3"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end

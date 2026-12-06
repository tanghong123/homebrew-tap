class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.616.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.616.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "1d2709e8dbc2e834d301700fd81b3df91c8dea8b2542068c352ef86d9cb5e052"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.616.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "3824d2362943be1036ff6dd40456011e18e86c942c868551c7ba5e7c868cbb45"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.616.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c9f6484d6bbd04faf2322135cdc594df3770fee705ec42b69b0024bd7fd2b6bc"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.616.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "72eb3f0d6cff46141c292753f75a43ef2f8a7b3f7328e5cc133caf7983ac55ed"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

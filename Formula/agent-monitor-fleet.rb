class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.722.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.722.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "2cf35a3df546631f588028a00eb5dda5c51d3ada844e0bcc1bff6756b88c1eb1"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.722.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "2f200b3fff1c7e2c928870c0971d99cf5bb574f8b818dbd6dfe04ba0766ac437"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.722.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2a36aa615660102e7223ca333c3b41bc878ef1c8ac43320d0b877cd9d771dffc"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.722.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "416ca04f1543d0448661161d32b244ce6e7af5fdef11168d2280da0d995f8aec"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

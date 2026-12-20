class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.692.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.692.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "c617e2769b807bd64e688a98ce2987688bbf255fdc7f90ea01dc1307d99fb8d3"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.692.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "9d839735d5b1135f1fd366fd9ac444d8c8faf2cea1e37f5524ca4eae602f95ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.692.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b1b38c2bf684fc14b1d366afda49ff10f4e87b5283f85eb79788fbe181f5783a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.692.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "99789ed06b5aaffb25d1919098834b06274cfab1706e0505a2fe308d4b0e39df"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

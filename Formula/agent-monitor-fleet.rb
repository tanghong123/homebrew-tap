class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.624.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.624.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "faf703e9cb6a68cb6096d1982419b804b0c8b7f5153f1017d99ee187b03fe2c7"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.624.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "73753aad7712ae10f43e8688aa0405db12b50d0e66119feedaabc844230ba470"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.624.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8e2037a375c4656fbe92ec364418382dcfe0171c7d65066e33db23355acc685d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.624.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "730679cfc845aa840ebe541d9c6be7e19d0b36acf1768ef5f33291ce80f7f910"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.653.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.653.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "ac165ed70d243953fbb9119af0c69cfa336b57ecb059abe4b128eaf76305ce11"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.653.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "ea788d881b080b64948156a7b92b6c45bb8a52dc0fbb3a7a90541f9d83f982cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.653.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "df754a8ff1addba7a906ad63109dd0b467e767c18cdefdfa3ab04d91e52a984c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.653.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "63aef2d75f86954059bd9e8ba34180bf5aa9e56a4a701ff854d55c778bc9223e"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

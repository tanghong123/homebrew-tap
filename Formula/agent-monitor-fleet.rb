class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.664.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.664.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "1822938c8978b5958e3153c9eb06c70e0f8a18718114a8fb9fc115f8be423a7e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.664.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "c38703fb0573ad19b804756f1ff541513f94cf53fcd0ddf44df133201e831440"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.664.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cb327cc75166d1b36ce6ff577503577280889306b3eb07c9786f64e5c8422415"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.664.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0ccf97e95555aceaf8dc2feb4f0b4feb9aa8543f78e1e29a65c9de0ab295fa6a"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

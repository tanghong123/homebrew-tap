class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.665.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.665.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "cf50af04020654a56959c4218530a2113061fbe2bc148f6ac6bf2a483ab7c98a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.665.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "41b3f27e6a067ccef9beee7bba11f6f5e2cab58030120ba5e9673b8e0fbe89c8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.665.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f67eeb431320b979e97fa0638e60fc7f0696622c85e745f3d2db5e985156a863"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.665.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "37fafa87f50527282cf7abecc68b202353e05de1bb420d39854546a63e62e6e9"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

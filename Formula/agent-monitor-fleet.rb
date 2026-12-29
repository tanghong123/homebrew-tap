class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.723.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.723.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "9c0d66acbd131963be06bd68edacb7c576388ed937c3940872482e5d3fe1dbe0"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.723.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "1936b1fe1e84f997cc38276587b54525d51467ffbe52bd8bbdd8ae326c485257"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.723.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "19e2d271cc90dc7d165ac0877de9c52896a7d4c87e689f29efb8af04dbe2483f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.723.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fd2867532989dbeef277b046644876d016255e775afb2ea28a663474bafb9b20"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

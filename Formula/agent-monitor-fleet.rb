class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.643.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.643.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "5fe278a044f820e526f44bdf2351c21959b64bfc03b4ea965d0160f90449279a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.643.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "1f85c04ddbc80bb8221d83763fb4cd91c4e5a1a61083a171f241a4b596f91aa5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.643.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "30853e1028e13362150ac20b51c5353de15727c059387586cccdf5191190f7e7"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.643.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "848dd29fc95f5ef19c15a195ae4af2c81414f2d003d1bfe14f220064b136abf9"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.727.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.727.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "a3dc35585f8d3f3dce19d4c2a59d64f927fc68e57bb667383533084532b0b45e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.727.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "328074b3dd8a2d9b86588df433d3df9fdeaf2d6c21f20f8c49d8f87a02ee41f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.727.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5c0428c0818efc76f55629dbd200bf0ddba95d3ce0965eb19fff93edd222301e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.727.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "161d7b26981c1da3ac597d885772eef6dbe6d653f0d69fcf8e39fa46689aaa2a"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

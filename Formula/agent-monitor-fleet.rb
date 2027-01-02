class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.743.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.743.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "4777f1125c0957f82960f5beb1fec63a01f2a505f05ad2f3bac94d6852ae55ec"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.743.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "3fa0cb0bf30c8019ddb9677614bb4a5d468dc6c93db69a7a4dbc1a0df0f03da4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.743.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d8216decabb8664290ad277297a7208e60c59c1caae4727700001c347fa7f9fb"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.743.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e7b73c9c67656dff5f381d9ff78a2200d49bb7017fb3046f43f9bd97406c1b8f"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.707.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.707.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "53bb5405cd4e577f8040f3445def8e066547780eff780e02c3a18e7ed83c7a6a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.707.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "27d1ee9235dd8002cde0038889677b93fb7ac5f964a735bc3d51c8f60ac0b59e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.707.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9ed424df19f1ee7fe0e6ea6da477420c813cf686dd79913e74e08105c658bb94"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.707.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5f77abe0434169b672ac41efdf7777b9425635422113b5046702c338876c0e5e"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

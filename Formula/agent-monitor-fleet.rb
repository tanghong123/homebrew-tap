class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.712.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.712.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "4b33c08484e6c659c6e7f95233909d253d7cbdbc22c22777eab1ab315b8415b9"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.712.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "69356c10f9fa787a86a1c8ed696aa03a639d48adf8c8c02de0b93648e35b041e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.712.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7ba858ca50da30a912b51743f90dbf3473fedbda94e3039d89a2f075f18e8c23"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.712.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a6961d004353c132f5ee786cc8573195a813c62dc1fcd5ccea32bb8ac854cd90"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

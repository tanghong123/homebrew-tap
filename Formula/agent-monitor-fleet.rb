class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.649.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.649.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "696cea23bdcd44fa5c456783fa696a6c352e68d8ea9fa70dc0a7b3bfaaa546ab"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.649.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "c43bf1c96f82d4109188dab0f00e7b23ea7e8d75bd2ce6ab6b92d647f199effb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.649.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "dd19dd041a9df521cbd8431c9dac213fdbd2bfa0ab27dca589b4a74458203abe"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.649.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "df0f2110386b7f93eb45fc7d2c77fdb05607f94c8a4b79da8f236587d316185d"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

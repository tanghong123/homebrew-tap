class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.663.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.663.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "d3ce3d1c8a22583e53028bc2328e39f9bca675d07a143586efdffd60965708bd"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.663.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "dc9dceb0d4bd14f9d7e9a3526fe6d207227ec0027a7eafdd4fa0ba154eec6d5e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.663.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "eb9c73887bc3de775e4ea71c4711f63ae83a2594805863d02619e395b073bd63"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.663.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "52c127b85bc99f48e42357f3d56dcadc7f3d4d135b58248eaf68d9cdaec093f8"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.670.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.670.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "583bb8fb6b6680af9ae4f349486052a8d63c3aeb5196c18c5020c7e3c8a08bc1"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.670.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "a33b2058692667f476c24a761ee2334b4a66ecb6b3846eea248f565f99a1c5e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.670.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8afc3d44f77f5d19f58f84a34344456f64acb8841c6791ec31ce9989c6e70f2b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.670.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2a1ff44a00a4bfbad63948fbff181918fed37f34330e9f9cff2a53755e8aa466"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

class AgentMonitorFleet < Formula
  desc "Several machines' agent-monitor pages behind one loopback page"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.595.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.595.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "203cc144bc6928c7b56507cd5d7b8b8d8d363109dbb367d1513f32bd59974c06"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.595.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "5df6f14b712d6ad93485e5a3b29295ea7aa7875a08efc668c6220e02e7cbd059"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.595.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3fa1f26658acb040c6d3377b14af8343cba1e6e115cc201d277a84fb251310ad"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.595.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2000f72fece1f5710ca2dbaa148029a6f8f14ab74b27fd0e516aecaf41612a1b"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

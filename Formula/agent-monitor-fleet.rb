class AgentMonitorFleet < Formula
  desc "Several machines' agent-monitor pages behind one loopback page"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.590.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.590.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "fd55234afbb3f8667bef0312043e115db95e71e5e5b94ecff5e10c706cb82939"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.590.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "611ded29d55100b15e5ed652dd696b3a4418f3729becf0b40117026bf99fb00e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.590.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "54607e497bcb6ff4436bdf2fc4b46f871906475e5db8c29c01fe5ba28ad8f1a5"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.590.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "083fe64b56590cd9033e2bf0f84bbeab070d1682bfff66d158ebe36f4d79a7b7"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

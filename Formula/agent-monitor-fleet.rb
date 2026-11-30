class AgentMonitorFleet < Formula
  desc "Several machines' agent-monitor pages behind one loopback page"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.588.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.588.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "9859b36b4983ea6e657deaedf19f7e0f8211cde6d00df45667c27acbb157badb"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.588.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "c5d383796044b252ad1fd61a8c0d3b183a0579d938208263086166c9d50b1bea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.588.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c669516bc9cc35072a2614aeb850149d54a5438e48acc1aca6caba4d10daeb42"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.588.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ff174679cd8591e20d66a2420c1eea24e078ceaa52f4012d9d6609450057cf83"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

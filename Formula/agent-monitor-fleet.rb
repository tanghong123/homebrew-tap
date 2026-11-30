class AgentMonitorFleet < Formula
  desc "Several machines' agent-monitor pages behind one loopback page"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.589.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.589.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "9458b488423a33b2f76fc734a7bfd414660aa2ff2fd5e3fafb2546df27fdc0e0"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.589.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "44a0bc5d6050cfe91d8ffffd6a84922d8bf3ef56c2922a11bb59037ea931630b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.589.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f204f6cede43dbd2f352ec30479ecf2ce8c518b5590f692940d147c48606fb90"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.589.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9308d40c9aaa1372be597536ec0ef40920f031109622c7597b2b1d79183a00ea"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

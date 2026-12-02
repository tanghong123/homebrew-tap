class AgentMonitorFleet < Formula
  desc "Several machines' agent-monitor pages behind one loopback page"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.601.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.601.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "920bccafe2e27588975532267ce1e68c3c1039b0dc4ee27c8e2a73d8ad9be868"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.601.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "2a5033ff13881666c0e276ca596646ceae90dc67df716b0f05631dfdf30fa4e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.601.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "412888bfd1d026e9b2bd13067654b1b0989c0c94321decf51e9339ec2eadb2f5"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.601.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "67f6009e59abaf85877f3aaa696d02edeccbf029bfc8a7cfc0b277b49093f103"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

class AgentMonitorFleet < Formula
  desc "Several machines' agent-monitor pages behind one loopback page"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.581.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.581.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "fc6ef37a7147c285fe714fb2fe0abdfd92a5d9f95490e03583049cb4f5cd0dd9"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.581.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "d1006620a49514baf447b29c09d55f9c423d75b734597a8d64f0096a64d4a8a1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.581.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cede7def8da8f21c9b9da47a22d8d62940d60c9a7cf5655ce084b77266887863"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.581.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "36111e9461cf2e1c8ea3e65676a45cde26a9decab5a52f750b0136a4f38e8e7b"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

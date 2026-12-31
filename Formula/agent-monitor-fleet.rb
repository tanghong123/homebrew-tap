class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.738.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.738.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "7b38e19786a59417117c33ccb11e807d8085b126da931177c12c3008cfa15085"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.738.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "aefe07432aa63422ae49ca54b1d038632c3e6a0b79e7b2ef10be5a631036fbb7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.738.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8d842d258fe30b91c09cfe1618eebb68a832019c3a06d8348449007bdc8b6d24"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.738.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0821bad108283565f889f16a9adaf51a133ffed509e98829915406362e59a91e"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

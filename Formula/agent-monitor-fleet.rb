class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.714.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.714.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "0727d5a64ec2896eb7accb1f349fc3099510c376a7034fe6af1ac71d39ea15e3"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.714.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "d1450dd9b0f3b99beb4009ac9d945da344daf36ade970d8c3e663c382f32a1b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.714.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9873dc5d340cf84f072817b6baf27bf76f81f0c7b1eb0d50a4b5748bf4999e8c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.714.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3b58847251817d1161abe8dfb2e20d387d148cb685872e04c20dbb5e6cf92b32"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

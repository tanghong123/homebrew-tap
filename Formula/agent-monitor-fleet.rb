class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.697.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.697.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "6e228fac3ec54056e157c3bff34b0c5b8aec057e92731824957a011e46aa137e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.697.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "f4005d421903f7978a6aa8b31b9af4235e03008b670e3e5917f3b88d1a64c39c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.697.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a7a0cd5a3a24f1ee50accf655830074b0544ade65d6fdb1fbce456f4b8b06821"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.697.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8bb56562fc7f1f50594947dd7b5045ef82fd5191b469a1ff58210599525c66da"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

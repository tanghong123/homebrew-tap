class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.691.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.691.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "ca0c6e1f6afb28befebb765978f77aabaf8fccb18c9e28ae1c076ae66539fbe3"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.691.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "ad1de92429b94a27de16c3c508e951de81e0381ff21a4f5cb8ea6b699ade40e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.691.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8e3c40d8c76ca96614cfa9a11fa35b8f1496db0ff00da56fb108f844f8570e83"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.691.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a744e98426b4bdd6414669b583e2c46112be43b04de605da4d4d1365ca0e15a9"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

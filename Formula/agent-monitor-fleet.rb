class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.609.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.609.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "3c03de6a9f56229e475b108dd23b5b614d8f325edf14e5219ed4d5beaf775758"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.609.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "c36f8251dba5b0791d3c57dc4adcd5a85a37c9b372e9050ff7cd45a5bf69b647"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.609.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "61f06ad46870fea99c4e62874696d05fd1679221eb8b1e1e8e2df2a68ea0237b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.609.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "060199ebb73b850fbf9589208b77dc512bdaeab46aeb0da47b60c487bc2aff94"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

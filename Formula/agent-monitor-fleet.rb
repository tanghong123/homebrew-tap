class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.730.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.730.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "f93ed77eb8591a3282898fc2f462a382b0a6e246fd54a03258a72afccb3ec333"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.730.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "e700e526bcdf120b50c7d1654a8b93373475a50c5f0d495b397d483f403c8a6a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.730.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6bc6111be7796ccf6df562e4a0d06ee144b3542223ab3b5839c197ff763a1574"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.730.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "afa4573c2179fcd1b01e887666d5cd4119c01c64db05df2603897ce976fcb489"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

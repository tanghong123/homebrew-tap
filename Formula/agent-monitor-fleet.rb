class AgentMonitorFleet < Formula
  desc "Several machines' agent-monitor pages behind one loopback page"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.587.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.587.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "efc5edea2333efae75fe0f5b9ea86883e67688a59dcdf46b5f8124960c5b4b6f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.587.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "ca37621708ecf46300ed7d89642506216bb98db830ea1a8dcf4a73637757c746"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.587.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "89f89efa83f2b9dd900caf737f035a02ebcc0dc25454255a7c73ebafef047fef"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.587.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "dd5a6db390f5c33dd575aeb055b911adc8cdcd1a1e45c8dbf14569c53ac46af0"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

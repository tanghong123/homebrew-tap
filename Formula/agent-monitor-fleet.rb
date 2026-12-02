class AgentMonitorFleet < Formula
  desc "Several machines' agent-monitor pages behind one loopback page"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.598.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.598.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "cfe4ab80478888936ee64081b9f6058cf253d9660242e9ee09414ede48b86377"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.598.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "a1694dbccc618c0316e709286d162626fdefcf7cc12e37f0d51ad79f42584aaa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.598.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f3527bc588aaeaf117497b5b2e8c7c3c83884b944d4199df08a483e2b92b2640"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.598.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1c3e235d2dac88bc2be3ad79cab989a6b59ec6f0d63f0171754165d163164f22"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end

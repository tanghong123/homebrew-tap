class Steward < Formula
  desc "Check a dev box against a plan's step headers"
  homepage "https://github.com/tanghong123/homebrew-tap"
  version "0.5.1"

  # Binary-only distribution: the source repository is private; prebuilt binaries ship as release assets on this
  # tap itself.
  on_macos do
    on_arm do
      url "https://github.com/tanghong123/homebrew-tap/releases/download/steward-0.5.1/steward-0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "07c2c91a97ebcd8564a61a5a1e4bd668a06e05be4bb26c4e0a4700a5f7f9f587"
    end
    on_intel do
      url "https://github.com/tanghong123/homebrew-tap/releases/download/steward-0.5.1/steward-0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "f358fc27e6de8d5c1de649c2dbd85575d00019120da22cd596af438de9c78fa6"
    end
  end

  def install
    bin.install "steward"
  end

  test do
    assert_match "steward #{version}", shell_output("#{bin}/steward --version")
  end
end

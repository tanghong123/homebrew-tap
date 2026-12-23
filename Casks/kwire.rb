cask "kwire" do
  version "2.6.3"
  sha256 "985c2a8d5abb3154f9edba85226026184e3183985707b55fc9ab7b2db7747bea"

  # Copied from kwire's (private) release to this public tap's Releases, as Crux's are.
  url "https://github.com/tanghong123/homebrew-tap/releases/download/kwire-#{version}/Kwire_universal.app.tar.gz"
  name "Kwire"
  desc "Desktop app for downloading reading lists from Library Genesis"
  homepage "https://github.com/tanghong123/kwire"

  depends_on macos: :big_sur

  app "Kwire.app"

  zap trash: [
    "~/Library/Application Support/Kwire",
    "~/Library/Application Support/kwire-tui",
  ]
end

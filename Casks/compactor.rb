cask "compactor" do
  version "26.11.29"
  sha256 "5aee4182852bbfdb774b37d5c3cef70846b3c74d633b8e6ac9b2a82011f28bff"

  url "https://github.com/coderscantina/compactor/releases/download/v#{version}/Compactor-#{version}.dmg"
  name "Compactor"
  desc "See where disk space goes and remove what you mark"
  homepage "https://github.com/coderscantina/compactor"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Compactor.app"

  uninstall launchctl: "com.coderscantina.compactor.helper"

  zap trash: [
    "~/Library/Application Support/com.coderscantina.compactor",
    "~/Library/Saved Application State/com.coderscantina.compactor.savedState",
  ]
end

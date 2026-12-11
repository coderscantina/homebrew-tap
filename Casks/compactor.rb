cask "compactor" do
  version "26.12.11"
  sha256 "a29008b01d076920e49c04ceda4afc86ae2774d391447667263684fc2fefb2eb"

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

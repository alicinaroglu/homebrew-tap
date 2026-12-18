cask "nabiz" do
  version "1.3"
  sha256 "88ba89edb7ee26ee3a34627139136f0883950d950dda9f9c755a5fe23b236cd5"

  url "https://github.com/alicinaroglu/nabiz/releases/download/v#{version}/Nabiz.dmg"
  name "Nabız"
  desc "Menu bar monitor for CPU, memory, disk and temperature, built for developers"
  homepage "https://alicinaroglu.github.io/nabiz/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Nabız.app"

  zap trash: [
    "~/Library/Caches/app.nabiz.mac",
    "~/Library/HTTPStorages/app.nabiz.mac",
    "~/Library/Preferences/app.nabiz.mac.plist",
  ]
end

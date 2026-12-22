cask "lightbulb-spark" do
  version "3.0.11"
  sha256 "fcc73d1fcfe04a33a1213d5300bc4b52f0f49872f7ce4b9c8f815f35576e6d7e"

  url "https://github.com/TheLightbulbCompany/lightbulb/releases/download/spark/Spark-#{version}.dmg"
  name "Spark"
  desc "Voice assistant that does the clicking in your apps"
  homepage "https://thelightbulb.company/"

  livecheck do
    url "https://thelightbulb.company/spark/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Spark.app"

  uninstall quit: "company.thelightbulb.spark"

  zap trash: [
    "~/.spark",
    "~/Library/Application Support/Spark",
    "~/Library/Preferences/company.thelightbulb.spark.plist",
  ]
end

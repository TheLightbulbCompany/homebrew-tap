cask "lightbulb-spark" do
  version "2.1.66"
  sha256 "ba6a9f01ef46f7115c6c20ee2dba5cafc1976290187e507eae2c44ce3565965e"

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

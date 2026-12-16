cask "lightbulb-spark" do
  version "2.1.67"
  sha256 "91048ce784bb77b29c71bd2a89ea732a27eb56003a3ca585f675eeca8b993847"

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

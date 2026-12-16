cask "lightbulb-spark" do
  version "2.1.69"
  sha256 "56e734dc07b36b42a4342b3945b75bd4049c54bc22f053d5780ba086196c6df4"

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

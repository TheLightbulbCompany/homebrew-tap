cask "lightbulb-spark" do
  version "3.0.7"
  sha256 "46450cb08fa933800834c76c581ea4429e214a857987c877b0d8606e09b8db51"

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

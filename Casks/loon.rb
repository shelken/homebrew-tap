cask "loon" do
  version "0.5.0.1022"
  sha256 "77a921a3f977aca6f61963ede065be31250619bc08a19194efeefb162efc4ffe"

  build = version.split(".").last
  url "https://github.com/Loon0x00/Loon4Mac/releases/download/#{version.major_minor_patch}(#{build})/Loon-#{version.major_minor_patch}-beta-#{build}.dmg"
  name "Loon"
  desc "Network tool"
  homepage "https://github.com/Loon0x00/Loon4Mac"

  livecheck do
    url "https://github.com/Loon0x00/Loon4Mac/releases/latest"
    regex(%r{href=.*?/tag/(\d+\.\d+\.\d+)\((\d+)\)["' >]}i)
    strategy :page_match do |page, regex|
      match = page.match(regex)
      next if match.blank?

      "#{match[1]}.#{match[2]}"
    end
  end

  auto_updates false
  depends_on macos: :ventura

  app "Loon.app"

  zap trash: "/Users/Shared/com.loon.Loon"
end

cask "loon" do
  version "0.5.0.1023"
  sha256 "fc428f22f60b5a3701b93e0b747f15242597ce51b0b21001c56c1547e6d399c4"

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

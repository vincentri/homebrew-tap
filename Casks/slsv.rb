cask "slsv" do
  name "slsv"
  desc "One slsv.yml, run locally on Floci, deployed to AWS."
  homepage "https://github.com/vincentri/slsv"
  version "0.3.1"

  livecheck do
    skip "Auto-generated on release."
  end

  binary "slsv"

  on_macos do
    on_intel do
      url "https://github.com/vincentri/slsv/releases/download/v0.3.1/slsv_darwin_amd64.tar.gz"
      sha256 "cf60eb0b5e6f0688a98f455f5de981c0b9ef5bf5b54bc5521a8aa843a61fc180"
    end
    on_arm do
      url "https://github.com/vincentri/slsv/releases/download/v0.3.1/slsv_darwin_arm64.tar.gz"
      sha256 "70a73ba119ad27f2f85e316af8efb725f1ba79e6aaf3e7a94f2d101f0f15c988"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/vincentri/slsv/releases/download/v0.3.1/slsv_linux_amd64.tar.gz"
      sha256 "fe15d291a7340f0f8bb5c12b206aaa738e7f466c5d1c062a6043c897b3f48d41"
    end
    on_arm do
      url "https://github.com/vincentri/slsv/releases/download/v0.3.1/slsv_linux_arm64.tar.gz"
      sha256 "391dfe936a39268480738d4fc78a045d04647bffab809a6a1b0961e755950e69"
    end
  end

  # The binary isn't notarized; drop the quarantine flag so macOS runs it.
  postflight do
    if OS.mac?
      system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{staged_path}/slsv"]
    end
  end
end

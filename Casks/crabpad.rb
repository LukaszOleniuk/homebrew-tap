cask "crabpad" do
  version "2.1.0"
  sha256 "cbbafd3be8ff683c38756f6465bc0606e3500ec2d822bb0db4a909ec5e2c9bdd"

  url "https://crabpad.app/download/v#{version}/CrabPad_#{version}_universal.dmg"
  name "CrabPad"
  desc "Fast, native Rust + GPUI Markdown editor — local-first, keyboard-driven, distraction-free"
  homepage "https://crabpad.app"

  auto_updates true
  depends_on macos: ">= :monterey"

  app "CrabPad.app"

  zap trash: [
    "~/Library/Application Support/app.crabpad",
    "~/Library/Caches/app.crabpad",
  ]
end

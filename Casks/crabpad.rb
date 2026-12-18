cask "crabpad" do
  version "2.1.1"
  sha256 "03821c5cabdb5f244284f30b2302bf45b8fd9eda98e9ec55b80f7a3a19e20f33"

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

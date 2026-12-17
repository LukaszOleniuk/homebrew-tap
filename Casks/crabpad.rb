cask "crabpad" do
  version "2.0.0"
  sha256 "5c606662a399b8f35eb8a24e99e075b0015018e8a1ad7cd74ce7909458d7b5a5"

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

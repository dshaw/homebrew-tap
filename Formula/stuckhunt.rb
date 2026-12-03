class Stuckhunt < Formula
  desc "N-up Rex session viewer and Duck Hunt cleanup game inside your terminal"
  homepage "https://github.com/dshaw/stuckhunt"
  version "0.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dshaw/stuckhunt/releases/download/v0.1.1/stuckhunt-v0.1.1-darwin-arm64.tar.gz"
      sha256 "ea953b507225827df5343a36611286d006768c148a44832c65900e0678735b07"
    else
      url "https://github.com/dshaw/stuckhunt/releases/download/v0.1.1/stuckhunt-v0.1.1-darwin-x64.tar.gz"
      sha256 "a7e1280da6311bacfb760ffc858378bb09136b676db1462a3a22d0603772c447"
    end
  end

  def install
    bin.install "stuckhunt"
    pkgshare.install "rex/stuckhunt.lua"
  end

  def caveats
    <<~EOS
      To launch Stuck Hunt as a floating overlay inside Rex (Shift+Cmd+D),
      add this line to ~/.config/rex/init.lua:

        dofile("#{opt_pkgshare}/stuckhunt.lua").register()

      Then reload Rex config:
        rex config check && rex config reload
    EOS
  end

  test do
    assert_match "Stuck Hunt", shell_output("#{bin}/stuckhunt --help")
  end
end

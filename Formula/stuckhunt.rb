class Stuckhunt < Formula
  desc "Rex session cleanup game — N-up Rex session viewer with Duck Hunt animations"
  homepage "https://github.com/dshaw/stuckhunt"
  version "0.1.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dshaw/stuckhunt/releases/download/v0.1.2/stuckhunt-v0.1.2-darwin-arm64.tar.gz"
      sha256 "476fa46fa0c70b816e82f045ed9c848f20a34296ff56becea67930c25b37dd73"
    else
      url "https://github.com/dshaw/stuckhunt/releases/download/v0.1.2/stuckhunt-v0.1.2-darwin-x64.tar.gz"
      sha256 "79283ae770e2b8678b8f6dd53899afc47d9659db380e28ad1eaee1888b741bd4"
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

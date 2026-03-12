class Pilotty < Formula
  desc "Terminal-first AI coding assistant"
  homepage "https://github.com/msmps/pilotty"
  version "0.0.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/msmps/pilotty/releases/download/v#{version}/pilotty-aarch64-apple-darwin.tar.gz"
      sha256 "04c52b305e1f52fb15022c026d231d655e4b28a9e2dc7aff779302d2f85573ef"
    end

    on_intel do
      url "https://github.com/msmps/pilotty/releases/download/v#{version}/pilotty-x86_64-apple-darwin.tar.gz"
      sha256 "9acf2a8aeff44a08fa2d06466999d5c174ba954b2d4b549a94c00cc3aaab6f08"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/msmps/pilotty/releases/download/v#{version}/pilotty-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e1288a9993e5b54c4f5539aa38ccff4c4dd529b56b7fbb08e06d204eb280ead0"
    end

    on_intel do
      url "https://github.com/msmps/pilotty/releases/download/v#{version}/pilotty-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d1bd95137cf358e78ddfdda37ae9b4e90aac16fc3bc1bee0b42ed2eb39d712cb"
    end
  end

  def install
    bin.install "pilotty"
  end

  def caveats
    <<~EOS
      Install Pilotty skills with:
        npx skills add msmps/pilotty

      If Node.js/npm is missing, install Node.js/npm, then run:
        npx skills add msmps/pilotty
    EOS
  end

  test do
    output = shell_output("#{bin}/pilotty --version").strip
    assert_match(/#{Regexp.escape(version.to_s)}/, output)
  end
end

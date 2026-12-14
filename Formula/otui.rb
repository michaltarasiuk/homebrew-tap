class Otui < Formula
  desc "Terminal app for viewing OpenTelemetry traces, metrics, and logs"
  homepage "https://github.com/michaltarasiuk/otui"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/michaltarasiuk/otui/releases/download/v0.9.0/otui-darwin-arm64.tar.gz"
      sha256 "dacf3177c6c630e3308fc0e427510a82f6bb4684d11610ffb928ade43e161951"
    end
    on_intel do
      url "https://github.com/michaltarasiuk/otui/releases/download/v0.9.0/otui-darwin-x64.tar.gz"
      sha256 "b31669da80b0b83d25e2eb819295d958e257ead67a4a0216da3cf071b20352bc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/michaltarasiuk/otui/releases/download/v0.9.0/otui-linux-arm64.tar.gz"
      sha256 "74285ef45456b5bcd6173d70c2874e5987042b2f5943f5b5e1a1c36b04095cac"
    end
    on_intel do
      url "https://github.com/michaltarasiuk/otui/releases/download/v0.9.0/otui-linux-x64.tar.gz"
      sha256 "3f265ef37e45a35a8179391dfa750eec7f9a3ddbb4bb6428a4b1f51ac2b1bb17"
    end
  end

  def install
    bin.install "otui"
  end

  test do
    assert_predicate bin/"otui", :executable?
  end
end

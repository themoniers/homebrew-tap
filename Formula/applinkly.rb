# typed: false
# frozen_string_literal: true

class Applinkly < Formula
  desc "Put the apps of this machine on their public AppLinkly addresses"
  homepage "https://applinkly.com"
  version "0.35.1"

  on_macos do
    on_arm do
      url "https://api.applinkly.com/v1/releases/applinkly-0.35.1-darwin-arm64"
      sha256 "be2f7e81d396f5bbb6b953e6223c23bf002f250f19d6f105300d27b2699a7445"
    end
    on_intel do
      url "https://api.applinkly.com/v1/releases/applinkly-0.35.1-darwin-amd64"
      sha256 "5807137800852b3499e572062a161912a0c6200035889fd70af1ba1ddee2a9c4"
    end
  end

  on_linux do
    on_arm do
      url "https://api.applinkly.com/v1/releases/applinkly-0.35.1-linux-arm64"
      sha256 "d1d5eccd766186c898d2f212edbf9a1020dd66bfefe9fed930230ab1d4ad31da"
    end
    on_intel do
      url "https://api.applinkly.com/v1/releases/applinkly-0.35.1-linux-amd64"
      sha256 "b147d6bbac115dc7c325a0ae8f71d68fa96e527b625b93121728cf0204fb62ae"
    end
  end

  def install
    binary = Dir["applinkly-*"].first
    chmod 0755, binary
    bin.install binary => "applinkly"
  end

  service do
    run [opt_bin/"applinkly", "service", "run"]
    keep_alive successful_exit: false
    log_path var/"log/applinkly.log"
    error_log_path var/"log/applinkly.log"
  end

  def caveats
    <<~EOS
      Next, connect this Mac to your AppLinkly account:
        1. applinkly service install   runs it in the background, now and at every login
        2. applinkly service login     shows a link and a code: open the link on any device
                                       signed in to AppLinkly and approve the code
        3. applinkly service status    should say who is signed in and that it is connected
      Then give your apps their addresses in the console: https://console.applinkly.com

      Rather try it in this terminal first?  applinkly start   (signs in, serves until Ctrl-C)
      Started it with "brew services start applinkly"? It is not signed in yet: run step 2.

      To remove it: first its service, its sign-in and its data, then the program:
        applinkly service uninstall
        brew uninstall applinkly
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/applinkly --version").strip
  end
end

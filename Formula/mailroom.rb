class Mailroom < Formula
  desc "Local mail testing server for developers and coding agents"
  homepage "https://github.com/coderscantina/mailroom"
  version "26.12.11-3c7530c"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/coderscantina/mailroom/releases/download/v#{version}/mailroom-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "0207d1b45b7b76839bafcfb94ff05e4e7f518042f8bbc7587cdacc8264dbdc0c"
    end
    on_intel do
      url "https://github.com/coderscantina/mailroom/releases/download/v#{version}/mailroom-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "9350083c552bea13fcacd5614cba681086d820fd5bbfc50c295faeaa7c60c60d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/coderscantina/mailroom/releases/download/v#{version}/mailroom-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "de2643d10aa1e06f3d2a702c6ddbe61ff8c457ce9530d5205696eaca06e068f8"
    end
    on_intel do
      url "https://github.com/coderscantina/mailroom/releases/download/v#{version}/mailroom-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8f8bdd415aa4d7f05fa65f3e050e2530991c46eaaf1ed450b2a781c199b0ecb0"
    end
  end

  def install
    bin.install "mailroom"
    # Sendmail mode answers to this name too, for sendmail_path and similar settings.
    bin.install_symlink "mailroom" => "mailroom-sendmail"
  end

  service do
    run [opt_bin/"mailroom", "serve"]
    keep_alive true
    log_path var/"log/mailroom.log"
    error_log_path var/"log/mailroom.log"
  end

  def caveats
    <<~TEXT
      SMTP listens on 127.0.0.1:1025 and the UI on http://127.0.0.1:8025, the ports
      Mailpit uses. Stop Mailpit first, or set other ports in ~/.config/mailroom/config.toml.

      Point PHP's sendmail_path, or any other sendmail setting, at:
        #{opt_bin}/mailroom-sendmail
    TEXT
  end

  test do
    assert_match version.to_s.split("-").first, shell_output("#{bin}/mailroom --version")
  end
end

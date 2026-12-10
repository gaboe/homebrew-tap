# typed: strict
# frozen_string_literal: true

# Open Pact client formula.
class OpenPact < Formula
  desc "Verifiable security checks for personally owned devices"
  homepage "https://github.com/gaboe/open-pact"
  license "MIT"
  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/gaboe/open-pact/releases/download/v0.12.1/open-pact-client-aarch64-apple-darwin"
      sha256 "345640bf6b748dcca240d61c4f297b4d4948fde3e635b365e9ba595d0bef2329"
    end

    on_intel do
      url "https://github.com/gaboe/open-pact/releases/download/v0.12.1/open-pact-client-x86_64-apple-darwin"
      sha256 "0789fb7031ca19cf169a8e228b2530ca3cd106c254e89827cdf5c499da5e65a2"
    end
  end

  # Generated from the published SHA256SUMS.
  def install
    if Hardware::CPU.arm?
      bin.install "open-pact-client-aarch64-apple-darwin" => "open-pact-client"
    else
      bin.install "open-pact-client-x86_64-apple-darwin" => "open-pact-client"
    end
  end

  test do
    assert_match "open-pact-client 0.12.1", shell_output("#{bin}/open-pact-client --version")
  end
end

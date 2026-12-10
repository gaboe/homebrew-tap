# typed: strict
# frozen_string_literal: true

# Open Pact client formula.
class OpenPact < Formula
  desc "Verifiable security checks for personally owned devices"
  homepage "https://github.com/gaboe/open-pact"
  license "MIT"
  url "https://github.com/gaboe/open-pact/releases/download/v0.13.0/open-pact-client-aarch64-apple-darwin"
  sha256 "7f5f2bab369475ec61e10d2533b5fd88fe79d902cc3c53eeeb6a760b572d620e"
  depends_on :macos
  depends_on arch: :arm64

  # Generated from the published SHA256SUMS.
  def install
    bin.install "open-pact-client-aarch64-apple-darwin" => "open-pact-client"
  end

  test do
    assert_match "open-pact-client 0.13.0", shell_output("#{bin}/open-pact-client --version")
  end
end

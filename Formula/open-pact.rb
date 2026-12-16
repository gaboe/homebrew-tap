# typed: strict
# frozen_string_literal: true

# Open Pact client formula.
class OpenPact < Formula
  desc "Verifiable security checks for personally owned devices"
  homepage "https://github.com/gaboe/open-pact"
  license "MIT"
  url "https://github.com/gaboe/open-pact/releases/download/v0.15.2/open-pact-client-aarch64-apple-darwin"
  sha256 "d624e2a8daa3ea624230ddece5707101ea3cf9ded5737d601fd8606c19772e08"
  depends_on :macos
  depends_on arch: :arm64

  # Generated from the published SHA256SUMS.
  def install
    bin.install "open-pact-client-aarch64-apple-darwin" => "open-pact-client"
  end

  test do
    assert_match "open-pact-client 0.15.2", shell_output("#{bin}/open-pact-client --version")
  end
end

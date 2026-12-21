# typed: strict
# frozen_string_literal: true

# Open Pact client formula.
class OpenPact < Formula
  desc "Verifiable security checks for personally owned devices"
  homepage "https://github.com/gaboe/open-pact"
  license "MIT"
  url "https://github.com/gaboe/open-pact/releases/download/v0.16.1/open-pact-client-aarch64-apple-darwin"
  sha256 "6dea0808f750ce5493004025c8060d945bbe52b13aa14a42950a14d263425805"
  depends_on :macos
  depends_on arch: :arm64

  # Generated from the published SHA256SUMS.
  def install
    bin.install "open-pact-client-aarch64-apple-darwin" => "open-pact-client"
  end

  test do
    assert_match "open-pact-client 0.16.1", shell_output("#{bin}/open-pact-client --version")
  end
end

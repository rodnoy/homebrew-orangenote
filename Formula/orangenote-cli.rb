class OrangenoteCli < Formula
  desc "CLI tool for audio transcription using Whisper AI (offline)"
  homepage "https://github.com/rodnoy/orangenote-cli"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rodnoy/orangenote-cli/releases/download/v0.2.0/orangenote-cli-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "e506d0924c53cae8869dab6499469cdc6b2feea551467d7c6bdcd7d6353d8dfb"
    end
    on_intel do
      url "https://github.com/rodnoy/orangenote-cli/releases/download/v0.2.0/orangenote-cli-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "67a93383554857a100dc8eaaa09cbe33bd0ff7ec543a1c51929bee69d1f329a0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rodnoy/orangenote-cli/releases/download/v0.2.0/orangenote-cli-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "333335f16a6967ade681ab4c2ef8199f1738cd1d01bc69f64945cf6690a58d76"
    end
  end

  def install
    bin.install "orangenote-cli"
  end

  def caveats
    <<~EOS
      To use orangenote-cli, download a Whisper model first:
        orangenote-cli model download base

      For better accuracy (especially for non-English languages):
        orangenote-cli model download medium

      Available models: tiny (39MB), base (140MB), small (466MB), medium (1.5GB), large (2.9GB)

      Example usage:
        orangenote-cli transcribe audio.mp3 --language ru --model medium

      For long audio files (>30 min), use chunking:
        orangenote-cli transcribe podcast.mp3 --chunk-size 5

      Documentation: https://github.com/rodnoy/orangenote-cli
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orangenote-cli --version")
    assert_match "transcribe", shell_output("#{bin}/orangenote-cli --help")
  end
end

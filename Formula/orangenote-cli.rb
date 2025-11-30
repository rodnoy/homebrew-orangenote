class OrangenoteCli < Formula
  desc "CLI tool for audio transcription using Whisper AI (offline)"
  homepage "https://github.com/rodnoy/orangenote-cli"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rodnoy/orangenote-cli/releases/download/v0.2.0/orangenote-cli-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "PLACEHOLDER_ARM64_SHA256"
    end
    on_intel do
      url "https://github.com/rodnoy/orangenote-cli/releases/download/v0.2.0/orangenote-cli-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "PLACEHOLDER_X86_64_SHA256"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rodnoy/orangenote-cli/releases/download/v0.2.0/orangenote-cli-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "PLACEHOLDER_LINUX_SHA256"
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

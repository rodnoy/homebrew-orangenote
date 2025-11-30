# Homebrew Tap for OrangeNote

This is the official Homebrew tap for [OrangeNote CLI](https://github.com/rodnoy/orangenote-cli) — a powerful command-line tool for audio transcription using Whisper AI.

## Features

- 🎙️ **Offline Transcription** — All processing happens locally, no data sent to servers
- 🌍 **99+ Languages** — Automatic language detection or manual specification
- 📁 **Multiple Formats** — MP3, WAV, FLAC, M4A, OGG input; JSON, SRT, VTT, TXT output
- ⚡ **GPU Acceleration** — Metal support on Apple Silicon
- 🔪 **Long Audio Support** — Automatic chunking for files over 30 minutes

## Installation

```bash
brew tap rodnoy/orangenote
brew install orangenote-cli
```

## Upgrade

```bash
brew update
brew upgrade orangenote-cli
```

## Quick Start

After installation, download a Whisper model:

```bash
# Download base model (140MB, good balance of speed/accuracy)
orangenote-cli model download base

# Or download medium model (1.5GB, better for non-English)
orangenote-cli model download medium
```

Transcribe your first audio file:

```bash
orangenote-cli transcribe audio.mp3 --language en
```

## Usage Examples

```bash
# Basic transcription
orangenote-cli transcribe interview.mp3

# Russian language with medium model
orangenote-cli transcribe podcast.mp3 --language ru --model medium

# Create SRT subtitles
orangenote-cli transcribe video.m4a --format srt --output subtitles.srt

# Long podcast with chunking (recommended for >30 min files)
orangenote-cli transcribe podcast_2h.mp3 --chunk-size 5 --model medium
```

## Available Formulae

| Formula | Description | Version |
|---------|-------------|---------|
| `orangenote-cli` | CLI tool for audio transcription using Whisper AI | 0.2.0 |

## Supported Platforms

- ✅ macOS Apple Silicon (M1/M2/M3/M4)
- ✅ macOS Intel (x86_64)
- ✅ Linux x86_64

## Troubleshooting

### Model download issues

If you have trouble downloading models, check your internet connection and try again:

```bash
orangenote-cli model download base --force
```

### Memory issues with large models

If you get out-of-memory errors, use a smaller model:

```bash
# Use 'small' instead of 'medium' or 'large'
orangenote-cli transcribe audio.mp3 --model small
```

### Long file transcription issues

For files longer than 30 minutes, always use chunking:

```bash
orangenote-cli transcribe long_podcast.mp3 --chunk-size 5
```

## Uninstall

```bash
brew uninstall orangenote-cli
brew untap rodnoy/orangenote
```

## Links

- 📦 [Main Repository](https://github.com/rodnoy/orangenote-cli)
- 📖 [Documentation](https://github.com/rodnoy/orangenote-cli/blob/main/README.md)
- 🐛 [Report Issues](https://github.com/rodnoy/orangenote-cli/issues)
- 📝 [Changelog](https://github.com/rodnoy/orangenote-cli/blob/main/CHANGELOG.md)

## License

MIT License — see [LICENSE](https://github.com/rodnoy/orangenote-cli/blob/main/LICENSE) for details.
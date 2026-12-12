# The Reflective Rust server joins the workspace

The server crate joins the Cargo workspace and connects to the agent and CSG crates. The [source comparison](https://github.com/zachshallbetter/reflective-rust/compare/557ad31b6c38bbed0e85648d2ce9915375c22663...97dbd644580624e158bb900f230d1fb83b39d428) is pinned to the revisions recorded in [comparison.json](comparison.json).

## Replay

With [Projections v0.5.0](https://github.com/githubnext/projections/releases/tag/v0.5.0), jq, and FFmpeg installed, run from this directory. The same saved comparison drives the still and the animation.

```sh
output=$(mktemp -d)
projections show --from comparison.json --theme dark --frames "$output/frames" --fps 8 --width 960 --height 600
jq -r '.frames | (.[] | "file \(.file)\nduration \(.durationMs / 1000)"), ("file \(.[-1].file)")' \
  "$output/frames/frames.json" > "$output/frames/frames.txt"
ffmpeg -loglevel error -f concat -i "$output/frames/frames.txt" -vf format=rgba \
  -fps_mode vfr -plays 0 -f apng "$output/change-dark.png"
```

For a new change, copy [the definition](projection.json) to `.github/projections/workspace-crates/projection.json` in a disposable checkout. From that checkout, run `projections compare BEFORE..AFTER -p workspace-crates --definition-revision working-tree --trust --output comparison.json` and replay the new comparison with the commands above.

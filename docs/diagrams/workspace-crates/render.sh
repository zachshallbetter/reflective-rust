#!/bin/sh
set -eu

if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <git-revision>" >&2
    exit 2
fi

cd "$(git rev-parse --show-toplevel)"
revision=$(git rev-parse --verify --end-of-options "$1^{commit}")
source_dir=docs/diagrams/workspace-crates
definition=.github/projections/workspace-crates
mkdir -p .github/projections
mkdir "$definition"
output=$(mktemp -d)
trap 'rm -f "$definition/projection.json"; rmdir "$definition"; rmdir .github/projections 2>/dev/null || true; rm -r "$output"' EXIT
cp "$source_dir/projection.json" "$definition/projection.json"
projections show "$revision" -p workspace-crates --definition-revision working-tree --trust \
    --output "$output/overview.json"
jq '.extraction
    | [.entities[] | select(.data.workspaceMember)
        | .label |= ltrimstr("reflective-rust-")
        | if .label == "cli" or .label == "server" then .kind = "entry-point" | .data.icon = "terminal"
          elif .label == "protocol" or .label == "csg" then .kind = "shared-model" | .data.icon = "database"
          else .kind = "crate" | .data.icon = "module" end] as $members
    | ($members | map(.id)) as $ids
    | {protocolVersion: 0, schema, entities: $members, relationships: [
        .relationships[]
        | select((.from as $from | $ids | index($from)) and (.to as $to | $ids | index($to)))
    ]}' "$output/overview.json" > "$output/crates.json"
projections show -p workspace-crates --from "$output/crates.json" --theme dark --width 620 --fit --scale 2 \
    --png "$output/overview-dark.png"
install -m 644 "$output/overview-dark.png" "$source_dir"
jq -r '.entities[].data.name' "$output/crates.json"

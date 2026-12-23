#!/usr/bin/env bash
# Create a new post (or draft) with front matter and an image folder.
#
#   scripts/new-post.sh "FMCW radar: IF amplifier" [project] [--draft]
#
#   project  file name (without .md) of a page in _projects/, e.g. fmcw-radar
#   --draft  create it in _drafts/ (no date, not published until moved to _posts/)
set -euo pipefail

usage() { sed -n '2,8p' "$0" | sed 's/^# \{0,1\}//'; exit 1; }

title="" project="" draft=0
for arg in "$@"; do
  case "$arg" in
    --draft) draft=1 ;;
    -h|--help) usage ;;
    *) if [[ -z "$title" ]]; then title="$arg"; elif [[ -z "$project" ]]; then project="$arg"; else usage; fi ;;
  esac
done
[[ -n "$title" ]] || usage

root="$(cd "$(dirname "$0")/.." && pwd)"
if [[ -n "$project" && ! -f "$root/_projects/$project.md" ]]; then
  echo "error: no project '$project' (available: $(ls "$root/_projects" | sed 's/\.md$//' | tr '\n' ' '))" >&2
  exit 1
fi

slug="$(echo "$title" | iconv -t ascii//TRANSLIT 2>/dev/null | tr '[:upper:]' '[:lower:]' \
        | sed -E 's/[^a-z0-9]+/-/g; s/^-+|-+$//g')"

if (( draft )); then
  file="$root/_drafts/$slug.md"
else
  file="$root/_posts/$(date +%Y-%m-%d)-$slug.md"
fi
[[ -e "$file" ]] && { echo "error: $file already exists" >&2; exit 1; }

mkdir -p "$root/assets/img/$slug"
{
  echo "---"
  printf 'title: "%s"\n' "${title//\"/\\\"}"
  echo "description: \"\"    # one-line summary for the post list and social cards"
  [[ -n "$project" ]] && echo "project: $project"
  echo "tags: []"
  echo "---"
  echo
  echo "Intro paragraph."
  echo
  echo "<!-- Images: ![alt]({{ \"/assets/img/$slug/photo.jpg\" | relative_url }}) -->"
} > "$file"

echo "created ${file#"$root"/}"
echo "images  assets/img/$slug/"

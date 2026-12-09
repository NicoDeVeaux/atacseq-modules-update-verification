#!/bin/bash
# Write <folder>/published-objects.tsv: every object each run published (BAMs and bigWigs included),
# as path relative to the outdir, size in bytes, S3 ETag (the MD5 for single-part uploads) and upload time.
# Lists metadata only; downloads nothing. Usage:
#   WORKDIR_BUCKET=<workdir-bucket> AWS_PROFILE=<profile> bash list-published-objects.sh
set -euo pipefail
: "${WORKDIR_BUCKET:?set WORKDIR_BUCKET to the Platform work bucket name}"
here=$(cd "$(dirname "$0")" && pwd)
tail -n +2 "$here/runs.tsv" | cut -f1,2 | while IFS=$'\t' read -r folder run; do
  prefix="atacseq-proof/work/results/$run/"
  out="$here/$folder/published-objects.tsv"
  printf 'path\tbytes\tetag\tlast_modified\n' > "$out"
  aws s3api list-objects-v2 --bucket "$WORKDIR_BUCKET" --prefix "$prefix" \
    --query 'Contents[].[Key,Size,ETag,LastModified]' --output text \
    | sed -e "s#^$prefix##" -e 's/"//g' | LC_ALL=C sort >> "$out"
  echo "$folder: $(($(wc -l < "$out") - 1)) objects"
done
# Should print nothing.
grep -l -e "$WORKDIR_BUCKET" -e "$(printf '%s' "$WORKDIR_BUCKET" | grep -oE '[0-9]{12}')" "$here"/*/published-objects.tsv || true

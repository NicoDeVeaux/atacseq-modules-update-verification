#!/bin/bash
# Zip the bioinformatic outputs of each Platform run into its evidence folder as outputs.zip.
# Needs AWS read access to the Platform work bucket (the agent sandbox cannot reach S3). Usage:
#   WORKDIR_BUCKET=<workdir-bucket> AWS_PROFILE=<profile> DENY_EXTRA=<local deny file> bash fetch-run-outputs.sh
#
# Public repo, so this is allowlist-only and fails closed:
# - copies only peak, count, metric and QC-table files; never pipeline_info/ (execution report, trace,
#   timeline: Platform command line, queue, Batch job ids, Wave tokens) or multiqc/ (workflow summary);
# - rewrites the bucket name and AWS account id to placeholders;
# - then scans every file for Seqera/infra identifiers and, on any hit, writes no zip for that run and
#   prints the hits.
set -euo pipefail
: "${WORKDIR_BUCKET:?set WORKDIR_BUCKET to the Platform work bucket name}"
here=$(cd "$(dirname "$0")" && pwd)
acct=$(printf '%s' "$WORKDIR_BUCKET" | grep -oE '[0-9]{12}' | head -1)
scratch=${TMPDIR:-/tmp}/atacseq-run-outputs-allowlist
mkdir -p "$scratch"
# aws s3 sync never deletes local files, so a reused folder would zip stale files outside the allowlist.
for d in "$scratch"/atacproof-*; do
  [ -e "$d" ] && { echo "stale $d: remove $scratch first"; exit 1; }
done

deny="$scratch/deny.txt"
printf '%s\n' "$WORKDIR_BUCKET" "$acct" arn:aws ASIA AKIA X-Amz- ephemeral > "$deny"
# Org, workspace, compute env and queue names: one per line in a local file kept out of this repo.
if [ -n "${DENY_EXTRA:-}" ]; then cat "$DENY_EXTRA" >> "$deny"; fi

# folder  run name (outdir under atacseq-proof/work/results/)
runs="
srctl atacproof-srctl-3
fc-mixed atacproof-fc-mixed-2
fc-se atacproof-fc-se-2
repctl-d1 atacproof-repctl-d1-2
repctl-d2 atacproof-repctl-d2-2
zeropeak atacproof-zeropeak-2
runctl atacproof-runctl-2
ctlctl atacproof-ctlctl-2
shift atacproof-shift-2
merge-r1 atacproof-merge-r1-2
merge-r2 atacproof-merge-r2-2
chromap-preseq atacproof-chromap-rglb-2
chromap-rglb atacproof-chromap-rglb-3
revctl atacproof-revctl-1
"

status=0
while read -r folder run; do
  [ -n "$folder" ] || continue
  dst="$scratch/$run"
  echo "== $run -> $folder/outputs.zip"
  aws s3 sync --only-show-errors "s3://$WORKDIR_BUCKET/atacseq-proof/work/results/$run" "$dst" \
    --exclude '*' \
    --include '*.broadPeak' --include '*.narrowPeak' --include '*.gappedPeak' --include '*_peaks.xls' \
    --include '*.annotatePeaks.txt' --include '*.saf' --include '*consensus_peaks*.bed' \
    --include '*.featureCounts.txt' --include '*.featureCounts.txt.summary' \
    --include '*.metrics.txt' --include '*.flagstat' --include '*.idxstats' --include '*.stats' \
    --include '*.ataqv.json' --include '*.FRiP_mqc.tsv' --include '*.count_mqc.tsv' \
    --include '*preseq*.txt' --include '*.lc_extrap.txt' \
    --exclude 'pipeline_info/*' --exclude 'multiqc/*'
  if [ ! -d "$dst" ]; then echo "EMPTY $run: nothing matched the allowlist"; status=1; continue; fi
  # grep exits 1 when nothing needs redacting; under pipefail that must not end the script.
  { grep -rlI -e "$WORKDIR_BUCKET" -e "$acct" "$dst" || true; } | while read -r f; do
    sed -i.bak -e "s/$WORKDIR_BUCKET/<workdir-bucket>/g" -e "s/$acct/<aws-account>/g" "$f" && rm -f "$f.bak"
  done
  hits=$(grep -rnaiF -f "$deny" "$dst" | cut -c1-200 || true)
  rm -f "$here/$folder/outputs.zip"
  if [ -n "$hits" ]; then
    echo "BLOCKED $run: identifiers left, no zip written:"; echo "$hits" | head -20; status=1; continue
  fi
  (cd "$dst" && find . -type f | sort | zip -q -X "$here/$folder/outputs.zip" -@)
  echo "allowlist zip: $(du -h "$here/$folder/outputs.zip" | cut -f1), $(unzip -l "$here/$folder/outputs.zip" | tail -1 | awk '{print $2}') files"
done <<< "$runs"
exit $status

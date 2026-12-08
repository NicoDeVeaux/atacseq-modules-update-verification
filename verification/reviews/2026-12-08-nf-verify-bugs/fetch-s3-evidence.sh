#!/bin/bash
# Fetch the work-dir files that only exist in S3 (the agent sandbox cannot reach S3).
# Needs AWS read access to the Platform work bucket. Usage:
#   WORKDIR_BUCKET=<workdir-bucket> bash fetch-s3-evidence.sh
# Fetches, into chromap-rglb/ (atacproof-chromap-rglb-3, MarkDuplicates on the Chromap merged library):
#   RESEQ_REP1.mLb.mkD.sorted.metrics.txt  (work 2b/44c92b, two runs of one library, RGLB RESEQ_REP1_T1 and _T2)
#   OTHER_REP1.mLb.mkD.sorted.metrics.txt  (work 31/aa0829, single-run control)
set -euo pipefail
: "${WORKDIR_BUCKET:?set WORKDIR_BUCKET to the Platform work bucket name}"
here=$(cd "$(dirname "$0")" && pwd)
w="s3://$WORKDIR_BUCKET/atacseq-proof/work"
aws s3 cp "$w/2b/44c92b280ac9a732fc966ab34e157c/RESEQ_REP1.mLb.mkD.sorted.metrics.txt" "$here/chromap-rglb/"
aws s3 cp "$w/31/aa0829d9de3938f6d5db40a60cc8de/OTHER_REP1.mLb.mkD.sorted.metrics.txt" "$here/chromap-rglb/"
# Picard writes one metrics row per LIBRARY: two RESEQ_REP1 rows (RESEQ_REP1_T1, RESEQ_REP1_T2) confirm
# that duplicates are counted per run, not across the merged library.
grep -A3 '^LIBRARY' "$here/chromap-rglb/RESEQ_REP1.mLb.mkD.sorted.metrics.txt"

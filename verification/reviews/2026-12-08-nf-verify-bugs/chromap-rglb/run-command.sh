#!/bin/bash
# atacproof-chromap-rglb-3 (Platform workflow 23BcnKnVbV9w8h, FAILED)
# As launched on Seqera Platform (AWS Batch SPOT, eu-west-1, Fusion 2.6, Wave); Platform served params.json
# from a short-lived URL and set input to this folder's samplesheet.csv uploaded as a dataset:
#   nextflow run 'https://github.com/nf-core/atacseq' -name atacproof-chromap-rglb-3 -params-file params.json -with-tower -r 911f1667f4f6d88d2f5c8f4629052f3a4fb4f7ba -profile test
# Outputs were published to s3://<workdir-bucket>/atacseq-proof/work/results/atacproof-chromap-rglb-3/ (private bucket);
# outputs.zip holds the peak, count and metric files, outputs.sha256 their checksums.
#
# Local rerun from this folder (Docker; results/ replaces the S3 outdir):
set -euo pipefail
cd "$(dirname "$0")"
NXF_VER=26.10.7 nextflow run nf-core/atacseq -r 911f1667f4f6d88d2f5c8f4629052f3a4fb4f7ba -profile test,docker \
  -params-file params.json -c nextflow.config \
  --input samplesheet.csv --outdir results

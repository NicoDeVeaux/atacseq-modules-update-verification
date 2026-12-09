# nf-core/atacseq dev bugs on real tools (2026-12-08)

Thirteen claims about nf-core/atacseq `dev` checked with real tools on Seqera Platform: eleven numbered bugs and two #448 items. Twelve are confirmed. For bug 2 the `-p` flag is confirmed, but it changes no single-end counts.

All runs use nf-core/atacseq [`911f1667f4f6d88d2f5c8f4629052f3a4fb4f7ba`](https://github.com/nf-core/atacseq/tree/911f1667f4f6d88d2f5c8f4629052f3a4fb4f7ba) (dev) with Nextflow 26.10.7 on AWS Batch (SPOT, eu-west-1), with Fusion and Wave. The inputs are nf-core test data or tiny subsets of it. The evidence is:

- the task scripts, read from Platform's task records;
- the task logs;
- the `### PROOF` lines that each run's postRunScript printed into the console log.

Each run folder holds its samplesheet, params, extra `nextflow.config` and postRunScript, plus a `tasks/` folder with the `.command.sh` of each task a claim rests on. Every file names its work-dir hash. The S3 work bucket is written `<workdir-bucket>`.

Each run folder also holds what is needed to rerun it and check its outputs:

- `run-command.sh`: the command as launched on Platform, and the same run locally with Docker (`NXF_VER=26.10.7`, pipeline commit `911f166`, the folder's samplesheet, params and config).
- `outputs.zip`: the run's published peak files, consensus SAF and counts, featureCounts summaries, and the Picard, samtools, preseq and ataqv metrics, made by [fetch-run-outputs.sh](fetch-run-outputs.sh). It leaves out alignments, coverage tracks, the genome, `pipeline_info/` and MultiQC.
- `outputs.sha256`: the SHA-256 of every file in `outputs.zip`.
- `published-objects.tsv`: every object the run published, BAMs and bigWigs included, with its size and S3 ETag, made by [list-published-objects.sh](list-published-objects.sh).

[runs.tsv](runs.tsv) lists every run with its Platform workflow id, profile, status, pipeline commit, Nextflow version and outdir. The outdirs are in a private S3 bucket; the files in this repo are the public record.

Total compute is about 13.1 CPU-hours (Platform `computeTimeFmt`). Task cost was about $0.07 per full run.

## Summary

| Bug | Folder | Platform workflow id | Status | Verdict |
|---|---|---|---|---|
| 1. A single-replicate control cancels merged-replicate peak calling | [srctl](srctl/) | `50qoTJaFzJXB64` | SUCCEEDED | CONFIRMED |
| 2. Consensus featureCounts always runs with `-p` | [fc-mixed](fc-mixed/), [fc-se](fc-se/), [fc-se-p-test](fc-se-p-test/) | `4MJAGrNi3gQsRb`, `HdVSVdlOZidYE` | SUCCEEDED | CONFIRMED (flag); no effect on SE-only counts |
| 3. The control's layout is not checked against its treatment | [srctl](srctl/), [revctl](revctl/) | `50qoTJaFzJXB64`, `257JTmcgusUnxL` | SUCCEEDED | CONFIRMED |
| 4. Replicates that name different controls get a nondeterministic merged-replicate control | [repctl-d1](repctl-d1/), [repctl-d2](repctl-d2/) | `1KQY3NR5cjCJmN`, `37to9dUZDVcEKN` | SUCCEEDED | CONFIRMED |
| 5. A zero-peak library is dropped from consensus counts | [zeropeak](zeropeak/) | `3FOtMVITWPN3qE` | SUCCEEDED | CONFIRMED |
| 6. A zero-peak library and the controls are dropped from ataqv | [zeropeak](zeropeak/) | `3FOtMVITWPN3qE` | SUCCEEDED | CONFIRMED |
| 7. Runs of one replicate that name different controls collide | [runctl](runctl/) | `3r9XqHXty1pBZE` | FAILED as predicted, then cancelled | CONFIRMED |
| 8. A control that has its own control is peak-called as a treatment | [ctlctl](ctlctl/) | `3mota4VmF5v32S` | SUCCEEDED | CONFIRMED |
| 9. With `--shift_reads`, merged-replicate consensus counts unshifted BAMs | [shift](shift/) | `IhhyzuTc4WqJp` | SUCCEEDED | CONFIRMED |
| 12. The versions YAML has no Workflow block | [srctl](srctl/) | `50qoTJaFzJXB64` | SUCCEEDED | CONFIRMED |
| 13. Picard merge input order is nondeterministic | [merge-r1](merge-r1/), [merge-r2](merge-r2/) | `2yso5lW6f3e3Q4`, `1b0xCfywTWFF6J` | SUCCEEDED | CONFIRMED (order only) |
| #448 Chromap sets RGLB per run | [chromap-rglb](chromap-rglb/) | `23BcnKnVbV9w8h` | FAILED later, in an unrelated task | CONFIRMED (mechanism) |
| #448 A PRESEQ retry drops its args | [chromap-preseq](chromap-preseq/) | `3BF1UUtnDWBdj9` | FAILED (this bug) | CONFIRMED |

## Bug 1: a single-replicate control cancels merged-replicate peak calling

In the samplesheet, `INPUT_A` (one paired-end replicate) is the control for `TREATED_A` and `UNTREATED_A`, which have two replicates each. The run used `-profile test`.

Only 4 `MACS3_CALLPEAK` tasks ran, and all are merged-library ([tasks/](srctl/tasks/)). No merged-replicate peak calling or consensus was submitted. Merged-replicate MarkDuplicates and bigWig did run for both treatments ([submitted-peak-and-mrp-processes.txt](srctl/submitted-peak-and-mrp-processes.txt)). The merged-replicate peak outputs are silently missing.

## Bug 2: consensus featureCounts always runs with `-p` (#464)

In both runs, the merged-library and merged-replicate consensus `featureCounts` commands contain `-p`:

- the mixed PE/SE nf-core test samplesheet ([fc-mixed/tasks](fc-mixed/tasks/));
- an all-single-end samplesheet ([fc-se/tasks](fc-se/tasks/)).

On SE data featureCounts logs `Paired-end : yes` and `WARNING: Single-end reads were found.` ([log](fc-se/tasks/MERGED_LIBRARY_CONSENSUS_SUBREAD_FEATURECOUNTS.log)).

The two Platform runs call different consensus peak sets (1901 vs 1742 features), so they cannot isolate the effect of `-p`. A local same-input test was run instead ([fc-se-p-test/RESULT.md](fc-se-p-test/RESULT.md)): subread 2.0.1 with the pipeline's consensus args, on a synthetic SE BAM of 20,000 reads and 400 SAF peaks.

- With and without `-p`, the counts are identical: 14,207 assigned, and 0 of 400 features differ.
- In one `-p` call over a PE BAM and an SE BAM, the PE column counts fragments (4,424 vs 8,351 reads without `-p`) and the SE column counts reads.

So `-p` does not change SE-only counts, but in a mixed run one matrix holds two units. The SAM/BAM inputs (5.4 MB) are left out.

## Bug 3: the control's layout is not checked against its treatment

From the same run as bug 1, all four calls use `--control INPUT_A_REP1.mLb.clN.sorted.bam`. TREATED_A_REP1/2 run `--format BAM`, and UNTREATED_A_REP1/2 run `--format BAMPE` ([tasks/](srctl/tasks/)).

The postrun flagstat ([run-log-proof.txt](srctl/run-log-proof.txt)) shows the mismatch:

- INPUT_A_REP1 is paired: 165,122 reads, all paired in sequencing, 164,984 properly paired.
- TREATED_A_REP1 has 56,435 reads, none paired.

A single-end treatment is called against a paired-end control with no check or warning.

### Reverse case: paired-end treatment, single-end control ([revctl](revctl/), `257JTmcgusUnxL`, 1.4 CPU-hours)

PE_VS_SE names the single-end SE_CTL as its control; PE_VS_PE has the same paired-end reads and names the paired-end PE_CTL, as a baseline. All six MACS3 calls run `--format BAMPE` and exit 0 ([tasks/](revctl/tasks/)).

| | Control fragments read | MACS3 note | broadPeak |
|---|---|---|---|
| PE_VS_SE_REP1 | 56,435 | mean fragment size in control is 0.0 bp | 0 bytes |
| PE_VS_SE_REP2 | | | 0 bytes |
| PE_VS_PE_REP1 | 82,492 | mean fragment size in control is 157.9 bp | 67,254 bytes |
| PE_VS_PE_REP2 | | | 48,051 bytes |

MACS3 reads the single-end control as zero-length fragments, so no region passes and the treatment gets no peaks, with no error ([macs3-log-excerpts.txt](revctl/macs3-log-excerpts.txt)).

## Bug 4: replicates that name different controls

The samplesheet is the same in both runs, and WT replicate 1 names INPUT_A while replicate 2 names INPUT_B. The only difference is a scheduling delay on one replicate's final sort (see each folder's `nextflow.config`).

| Run | Delayed | Merged-replicate MACS3 (WT) control |
|---|---|---|
| repctl-d1 | WT_REP1 | `INPUT_B.mRp.clN.sorted.bam` |
| repctl-d2 | WT_REP2 | `INPUT_A.mRp.clN.sorted.bam` |

The merged-replicate control depends on which replicate finishes first.

## Bugs 5 and 6: a zero-peak library is dropped

`SPT5_T30_REP1` is a tiny library of 181 fragments. MACS3 ran for it against SPT5_INPUT_REP1 and called no peaks ([log](zeropeak/tasks/MERGED_LIBRARY_MACS3_CALLPEAK_SPT5_T30_REP1.log)). The tiny FASTQs were uploaded to the work bucket, so the samplesheet names them under `<workdir-bucket>`.

- Bug 5: merged-library consensus featureCounts counts T0_REP1/2, T15_REP1/2 and T30_REP2. T30_REP1 is missing from the count matrix.
- Bug 6: `MERGED_LIBRARY_ATAQV_ATAQV` ran for the same five libraries only ([tasks/README.txt](zeropeak/tasks/README.txt)), with no task for T30_REP1 and none for the controls SPT5_INPUT_REP1/2.

## Bug 7: runs of one replicate that name different controls

The two runs of SPT5_T0 replicate 1 name different control replicates. They never group, so `PICARD_MERGESAMFILES_LIBRARY (SPT5_T0_REP1)` ran twice, once per run, each run alone becoming the whole "library" ([tasks/](runctl/tasks/)).

The replicate merge then failed with an input file name collision on `SPT5_T0_REP1.mLb.clN.sorted.bam` ([run-error.txt](runctl/run-error.txt)). The head job hung at "Finishing pending tasks" for about 6 h and was cancelled. The error had already reproduced, so the run was not relaunched.

## Bug 8: a control that has its own control

The samplesheet sets INPUT_A as the control of TREATED_A, and gives INPUT_A its own control, OTHER. The run had 3 `MACS3_CALLPEAK` tasks in total ([tasks/](ctlctl/tasks/)):

- INPUT_A_REP1 against OTHER_REP1;
- INPUT_A_REP2 against OTHER_REP2;
- merged-replicate INPUT_A against OTHER.

TREATED_A has no peak-calling task. The real treatment is silently dropped.

## Bug 9: with `--shift_reads`, consensus counts unshifted BAMs

Merged-library consensus featureCounts counts `*.mLb.clN.shifted.sorted.bam`, but merged-replicate consensus counts the unshifted `*.mLb.clN.sorted.bam` ([tasks/](shift/tasks/)).

## Bug 13: Picard merge input order

The same samplesheet was launched twice. The `--INPUT` order of each multi-input merge:

| Merge | merge-r1 | merge-r2 |
|---|---|---|
| LIBRARY T150_SE_REP1 | T1, T2 | T2, T1 |
| LIBRARY T15_PE_REP1 | T1, T2 | T1, T2 |
| REPLICATE T100_SE | REP2, REP1 | REP1, REP2 |
| REPLICATE T0_PE | REP2, REP1 | REP1, REP2 |

Three of the four merges change order between identical runs. An earlier local analysis found that only the `@PG` header IDs differ downstream, so this is order-only and belongs in nf-core/modules.

## #448: Chromap sets RGLB per run

The run used `--aligner chromap` and `skip_preseq: true`. `PICARD_ADDORREPLACEREADGROUPS` gives the two runs of one library different libraries, `--RGLB RESEQ_REP1_T1` and `--RGLB RESEQ_REP1_T2`. MarkDuplicates then runs once on the merged `RESEQ_REP1.mLb.sorted.bam` ([tasks/](chromap-rglb/tasks/)), so Picard counts duplicates per run rather than per library.

The run later failed in an unrelated task: MACS3 `--format BAMPE` read 0 fragments from the RESEQ_REP1 Chromap BAM ([note](chromap-rglb/tasks/MERGED_LIBRARY_MACS3_CALLPEAK_RESEQ_REP1.FAILED.txt)). Because of that failure, the MarkDuplicates metrics were never published. [fetch-s3-evidence.sh](fetch-s3-evidence.sh) copies them from the work dirs for anyone with read access to the bucket.

## #448: a PRESEQ retry drops its args

This was found by chance in the first Chromap run.

- Attempt 1 of `MERGED_LIBRARY_PRESEQ_LCEXTRAP (RESEQ_REP1)` runs with the configured `-verbose -bam -seed 1`.
- Attempts 2 and 3 run `preseq lc_extrap  -pe` with none of them, and the run ends with `max count before zero is less than min required count` ([tasks/](chromap-preseq/tasks/)).

## Not shown

- Twelve first launches failed before any task ran, because their outdir was outside the compute environment's writable prefix. They were relaunched as `-2`.
- `srctl-2` failed in its preRunScript and was relaunched once as `srctl-3`.
- `chromap-rglb-2` failed on PRESEQ (shown above) and was relaunched once as `chromap-rglb-3`.
- BAMs, bigWigs and full output directories are omitted.

This review is written by Claude Opus 5.5 on Nico DeVeaux's behalf.

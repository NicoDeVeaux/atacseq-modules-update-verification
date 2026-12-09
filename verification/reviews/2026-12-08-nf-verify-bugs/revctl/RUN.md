Run `atacproof-revctl-1`, workflow id `257JTmcgusUnxL`

nf-core/atacseq 911f1667f4f6d88d2f5c8f4629052f3a4fb4f7ba (dev), Nextflow 26.10.7, `-profile test`, AWS Batch (SPOT) with Fusion and Wave.

Bug 3 reverse case. PE_VS_SE (paired-end) names the single-end SE_CTL as its control; PE_VS_PE has the same reads and names the paired-end PE_CTL, as a baseline.

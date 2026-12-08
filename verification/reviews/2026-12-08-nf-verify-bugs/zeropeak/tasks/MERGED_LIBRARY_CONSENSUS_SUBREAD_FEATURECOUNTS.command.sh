# NFCORE_ATACSEQ:ATACSEQ:MERGED_LIBRARY_CONSENSUS_PEAKS:SUBREAD_FEATURECOUNTS (consensus_peaks)  hash 7a/0f0556  exit 0
# SPT5_T30_REP1 (zero peaks) is missing from the count matrix.
featureCounts \
    -F SAF -O --fracOverlap 0.2 \
    -p \
    -T 4 \
    -a consensus_peaks.mLb.clN.saf \
    -s 0 \
    -o consensus_peaks.mLb.clN.featureCounts.tsv \
    SPT5_T0_REP1.mLb.clN.sorted.bam SPT5_T0_REP2.mLb.clN.sorted.bam SPT5_T15_REP1.mLb.clN.sorted.bam SPT5_T15_REP2.mLb.clN.sorted.bam SPT5_T30_REP2.mLb.clN.sorted.bam

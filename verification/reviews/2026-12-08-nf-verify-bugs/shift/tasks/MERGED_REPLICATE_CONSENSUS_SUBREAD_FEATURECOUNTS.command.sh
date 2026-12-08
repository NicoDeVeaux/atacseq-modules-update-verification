# NFCORE_ATACSEQ:ATACSEQ:MERGED_REPLICATE_CONSENSUS_PEAKS:SUBREAD_FEATURECOUNTS (consensus_peaks)  hash a9/ee6357  exit 0
# --shift_reads: merged-replicate consensus counts the UNSHIFTED *.mLb.clN.sorted.bam.
featureCounts \
    -F SAF -O --fracOverlap 0.2 \
    -p \
    -T 4 \
    -a consensus_peaks.mRp.clN.saf \
    -s 0 \
    -o consensus_peaks.mRp.clN.featureCounts.tsv \
    OSMOTIC_STRESS_T0_REP1.mLb.clN.sorted.bam OSMOTIC_STRESS_T0_REP2.mLb.clN.sorted.bam OSMOTIC_STRESS_T15_REP1.mLb.clN.sorted.bam OSMOTIC_STRESS_T15_REP2.mLb.clN.sorted.bam

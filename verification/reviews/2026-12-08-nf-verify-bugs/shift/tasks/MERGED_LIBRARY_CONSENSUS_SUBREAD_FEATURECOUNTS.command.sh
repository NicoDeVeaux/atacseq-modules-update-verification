# NFCORE_ATACSEQ:ATACSEQ:MERGED_LIBRARY_CONSENSUS_PEAKS:SUBREAD_FEATURECOUNTS (consensus_peaks)  hash 69/2f4b83  exit 0
# --shift_reads: merged-library consensus counts the shifted BAMs.
featureCounts \
    -F SAF -O --fracOverlap 0.2 \
    -p \
    -T 4 \
    -a consensus_peaks.mLb.clN.saf \
    -s 0 \
    -o consensus_peaks.mLb.clN.featureCounts.tsv \
    OSMOTIC_STRESS_T0_REP1.mLb.clN.shifted.sorted.bam OSMOTIC_STRESS_T0_REP2.mLb.clN.shifted.sorted.bam OSMOTIC_STRESS_T15_REP1.mLb.clN.shifted.sorted.bam OSMOTIC_STRESS_T15_REP2.mLb.clN.shifted.sorted.bam

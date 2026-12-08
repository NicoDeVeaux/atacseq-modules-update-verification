O=s3://<workdir-bucket>/atacseq-proof/work/results/atacproof-repctl-d2-2;c(){ aws s3 cp $O/$1 - 2>&1||nextflow fs cat $O/$1 2>&1;}
echo "### PROOF aws=$(command -v aws) NXF_VER=$NXF_VER"
true

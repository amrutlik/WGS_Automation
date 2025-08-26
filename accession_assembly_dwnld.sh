#!/bin/bash
for i in `cat accession`; do ncbi-genome-download bacteria -F "fasta" -l "complete" -A "${i}" -o 24092; done

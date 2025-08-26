#!/bin/bash
p=`tput setaf 5`
y=`tput setaf 3`
b=`tput bold`
n=`tput sgr0`
echo "${p}${b}Author : Vishal Rahangdale${n}"
echo "${p}${b}Developed at : Himedia Laboratories Pvt. Ltd.${n}"
for i in `cat list`;
do
spades.py -1 HQ_reads/${i}_L001_R1_001.fastq.gz -2 HQ_reads/${i}_L001_R2_001.fastq.gz  -o error_corrected_reads --only-error-correction -t 10 -m 50
echo "${b}${y}###############################################
######### Error Correction Completed ##########
###############################################${n}"
megahit -1 error_corrected_reads/corrected/${i}_L001_R1_001.fastq.00.0_0.cor.fastq.gz -2 error_corrected_reads/corrected/${i}_L001_R2_001.fastq.00.0_0.cor.fastq.gz  -o ${i}/Assembly_megahit/ --min-contig-len 1000 -m 50 -t 10
echo "${b}${y}###############################################
######### Assembly_megahit Completed ##########
###############################################${n}"
spades.py -1 error_corrected_reads/corrected/${i}_L001_R1_001.fastq.00.0_0.cor.fastq.gz -2 error_corrected_reads/corrected/${i}_L001_R2_001.fastq.00.0_0.cor.fastq.gz  -o ${i}/Assembly_spades --only-assembler -t 10 -m 50
echo "${b}${y}###############################################
########## Assembly spades Completed ##########
###############################################${n}"
done
anvi-script-reformat-fasta ${i}/Assembly_megahit/final.contigs.fa --simplify-names --prefix contig -o ${i}/Assembly_megahit/assembly_megahit.fasta
anvi-script-reformat-fasta ${i}/Assembly_spades/contigs.fasta --simplify-names --prefix contig -o ${i}/Assembly_spades/assembly_spades.fasta
echo "${b}${y}##################################################
########## Assembly File Header Renamed ##########
##################################################${n}"
mkdir ${i}/AssemblyQC
cp ${i}/Assembly_spades/assembly_spades.fasta ${i}/AssemblyQC
cp ${i}/Assembly_megahit/assembly_megahit.fasta ${i}/AssemblyQC
quast ${i}/AssemblyQC/assembly_spades.fasta ${i}/AssemblyQC/assembly_megahit.fasta  -o ${i}/AssemblyQC/assembly_stats
echo "${b}${y}###############################################
##### Assembly comparision Completed ##########
###############################################${n}"

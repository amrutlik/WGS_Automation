#!/bin/bash
p=`tput setaf 5`
y=`tput setaf 3`
b=`tput bold`
n=`tput sgr0`
echo "${p}${b}Author : Vishal Rahangdale${n}"
echo "${p}${b}Developed at : Himedia Laboratories Pvt. Ltd.${n}"
mkdir raw_fastqc
mkdir raw_multiqc
fastqc raw_data/*gz -o  raw_fastqc
multiqc raw_fastqc -o raw_multiqc
echo "${b}${y}###############################################
############# RAW DATA QC Complete ############
###############################################${n}"
mkdir HQ_reads
ls raw_data/*_L001_R1_001.fastq.gz | sed 's/_L001_R1_001.fastq.gz//g' | sed 's|raw_data/||g' > list
for i in `cat list`; do fastp -i raw_data/${i}_L001_R1_001.fastq.gz -I raw_data/${i}_L001_R2_001.fastq.gz -o HQ_reads/${i}_L001_R1_001.fastq.gz -O HQ_reads/${i}_L001_R2_001.fastq.gz; done;
echo "${b}${y}###############################################
############# Trimming Completed ##############
###############################################${n}"
mkdir FastQC
mkdir MultiQC
fastqc HQ_reads/*gz -o FastQC
multiqc FastQC -o MultiQC
echo "${b}${y}###############################################
########## Trimmed DATA QC Completed ##########
###############################################${n}"

#micromamba activate /opt/envs/QC_env/;sh script1.sh;micromamba deactivate; micromamba activate /opt/envs/prokGenomeAssembly;sh script2.sh;micromamba deactivate;micromamba activate /opt/envs/prokGenomeAnnotation;sh script3.sh

#!/bin/bash
p=`tput setaf 5`
y=`tput setaf 3`
b=`tput bold`
n=`tput sgr0`
echo "${p}${b}Author : Vishal Rahangdale${n}"
echo "${p}${b}Developed at : Himedia Laboratories Pvt. Ltd.${n}"
for i in `cat list`;
do
megahit=$(sed -n '18p' AssemblyQC/assembly_stats/report.tsv | cut -f 3)

spades=$(sed -n '18p' AssemblyQC/assembly_stats/report.tsv | cut -f 2)

if [ $spades -gt $megahit ];then
   echo "${b}${y}#####################################################################
################ Spades Assembly Annotation Started #################
#####################################################################${n}"
   prokka --outdir ${i}/Annotation --prefix ${i} --mincontiglen 1000 --cpus 7 ${i}/AssemblyQC/assembly_spades.fasta # Before running the script change order id in "--prefix"
else
   echo "${b}${y}#####################################################################
############### Megahit Assembly Annotation Started #################
#####################################################################${n}"
   prokka --outdir ${i}/Annotation --prefix ${i} --mincontiglen 1000 --cpus 7 ${i}/AssemblyQC/assembly_megahit.fasta # Before running the script change order id in "--prefix"
fi
echo "${b}${y}###############################################
########### Annotation Completed ##############
###############################################${n}"
done

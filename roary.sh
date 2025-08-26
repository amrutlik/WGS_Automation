#!/bin/bash
# download all genbank assemblies for organisms in the clade found in phylogenomic analysis and do the annotation using prokka and then use .gff file for each assembly.
roary -f pangenome_result -e -n -v -r *gff -p 16
cd pangenome_result/
/home/bioit_mac2/roary_plots.py accessory_binary_genes.fa.newick gene_presence_absence.csv --labels --format png
/home/bioit_mac2/roary_plots.py accessory_binary_genes.fa.newick gene_presence_absence.csv --labels --format svg

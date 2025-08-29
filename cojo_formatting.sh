# Download GCST90444478.tsv.gz from GWAS catalogue(GWAS summary statistics))
GCST90444478.tsv.gz
--------------
#prepare BED file (chr, pos, pos, id)
zcat GCST90444478.tsv.gz | awk 'NR>1 {print "chr"$1"\t"$2"\t"$2"\t"$1":"$2}' > gwas_snps.bed
-------------
#Get dbSNP reference VCFs (GRCH37, ENSEBLME)
wget ftp://ftp.ensembl.org/pub/grch37/release-105/variation/vcf/homo_sapiens/homo_sapiens-chr*.vcf.gz
#(repeats for all *chromosomes)

#index vcf files with bcftools
bcftools index homo_sapiens-chr1.vcf.gz
#(repeats for all *chromosomes)
-------------
#S remove "chr" from the chromosome column in BED file
sed 's/^chr//' gwas_snps.bed > gwas_snps.nochr.bed

#Fix 0-based start / 1-based end for bcftools
awk '{print $1 "\t" $2-1 "\t" $3}' gwas_snps.nochr.bed > gwas_snps.fixed.bed
--------------
#Query rsIDs with bcftools

bcftools query -R gwas_snps.fixed.bed -f '%CHROM\t%POS\t%ID\n' homo_sapiens-chr1.vcf.gz >> snp_rsids.txt
#(repeat for all chromosomes)
---------------------
#remove duplicates
awk '!seen[$0]++' snp_rsids.txt > snp_rsids.unique.txt
-------------------
#Convert GWAS to TSV
zcat GCST90444478.tsv.gz | \
awk 'NR==1 {print "CHR\tBP\tA1\tA2\tBETA\tSE\tP\tN"} NR>1 {print $1"\t"$2"\t"$3"\t"$4"\t"$5"\t"$6"\t"$7"\t"$8}' > gwas_clean.tsv

#sort
awk '{print $1"_"$2, $0}' gwas_clean.tsv | sort -k1,1 > gwas_keyed.tsv
awk '{print $1"_"$2, $3}' snp_rsids.unique.txt | sort -k1,1 > snp_rsids_keyed.tsv

#join
join -1 1 -2 1 gwas_keyed.tsv snp_rsids_keyed.tsv > gwas_with_rsids.raw.tsv

#Clean up
awk 'BEGIN{OFS="\t"} {print $2,$3,$4,$5,$6,$7,$8,$9,$10}' gwas_with_rsids.raw.tsv > gwas_with_rsids.tsv

#cojo formatting w awk
awk 'BEGIN{OFS="\t"; print "SNP","A1","A2","freq","b","se","p","N"} \
     {print $9, $3, $4, $7, $5, $6, $8, 18532}' gwas_with_rsids.tsv > gwas_for_cojo.txt

ani@anita:~/GCTA$ ./gcta-1.95.0-linux-kernel-3-x86_64/gcta64   --bfile ldpanel/1000G.EUR.QC   --cojo-file 24cojo_nfl.tsv   --cojo-slct   --out cojo_out/nfl_stepwise
*******************************************************************
* Genome-wide Complex Trait Analysis (GCTA)
* version v1.95.0 Linux
* Built at Jul 21 2025 17:30:18, by GCC 8.4
* (C) 2010-present, Yang Lab, Westlake University
* Please report bugs to Jian Yang <jian.yang@westlake.edu.cn>
*******************************************************************
Analysis started at 13:27:25 EST on Wed Dec 10 2025.
Hostname: anita

Accepted options:
--bfile ldpanel/1000G.EUR.QC
--cojo-file 24cojo_nfl.tsv
--cojo-slct
--out cojo_out/nfl_stepwise


Reading PLINK FAM file from [ldpanel/1000G.EUR.QC.fam].
489 individuals to be included from [ldpanel/1000G.EUR.QC.fam].
Reading PLINK BIM file from [ldpanel/1000G.EUR.QC.bim].
5961159 SNPs to be included from [ldpanel/1000G.EUR.QC.bim].
Reading PLINK BED file from [ldpanel/1000G.EUR.QC.bed] in SNP-major format ...
Genotype data for 489 individuals and 5961159 SNPs to be included from [ldpanel/1000G.EUR.QC.bed].

Reading GWAS summary-level statistics from [24cojo_nfl.tsv] ...
GWAS summary statistics of 5912975 SNPs read from [24cojo_nfl.tsv].
Phenotypic variance estimated from summary statistics of all 5912975 SNPs: 0.663144 (variance of logit for case-control studies).
Matching the GWAS meta-analysis results to the genotype data ...
Calculating allele frequencies ...
Warning: can't match the reference alleles of 1821 SNPs to those in the genotype data. These SNPs have been saved in [cojo_out/nfl_stepwise.badsnps].
206 SNP(s) have large difference of allele frequency between the GWAS summary data and the reference sample. These SNPs have been saved in [cojo_out/nfl_stepwise.freq.badsnps].
2570558 SNPs are matched to the genotype data.
Calculating the variance of SNP genotypes ...

Performing stepwise model selection on 2570558 SNPs to select association signals ... (p cutoff = 5e-08; collinearity cutoff = 0.9)
(Assuming complete linkage equilibrium between SNPs which are more than 10Mb away from each other)
Finally, 4 associated SNPs are selected.
Performing joint analysis on all the 4 selected signals ...
Saving the 4 independent signals to [cojo_out/nfl_stepwise.jma.cojo] ...
Saving the LD structure of 4 independent signals to [cojo_out/nfl_stepwise.ldr.cojo] ...
Saving the conditional analysis results of 2570554 remaining SNPs to [cojo_out/nfl_stepwise.cma.cojo] ...
(0 SNPs eliminated by backward selection and 0 SNPs filtered by collinearity test are not included in the output)

Analysis finished at 13:44:44 EST on Wed Dec 10 2025
Overall computational time: 17 minutes 19 sec.

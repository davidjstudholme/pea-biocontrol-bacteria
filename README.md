# Bacterial biocontrol of pea downy mildew

This archive contains the bacterial genome analysis records for a study of *Bacillus* and *Pseudomonas* in the control of pea downy mildew, caused by *Peronospora viciae* f. sp. *pisi*. Use the [paper](https://doi.org/10.1111/ppa.70095) for the plant experiments and their interpretation, and the table below to find the sequence records for each published strain.

## Published sequence records

The paper’s [Data Availability Statement](https://doi.org/10.1111/ppa.70095) lists four strains under [BioProject PRJNA1150624](https://www.ncbi.nlm.nih.gov/bioproject/PRJNA1150624). The table preserves the published assembly versions. SRX identifiers refer to SRA experiments.

| Strain in paper | SRA experiment | GenBank assembly |
| --- | --- | --- |
| QST713 | [SRX25802839](https://www.ncbi.nlm.nih.gov/sra/SRX25802839) | [GCA_045108535.1](https://www.ncbi.nlm.nih.gov/datasets/genome/GCA_045108535.1/) |
| FZB24 | [SRX25802838](https://www.ncbi.nlm.nih.gov/sra/SRX25802838) | [GCA_045108515.1](https://www.ncbi.nlm.nih.gov/datasets/genome/GCA_045108515.1/) |
| K-11 | [SRX25793480](https://www.ncbi.nlm.nih.gov/sra/SRX25793480) | [GCA_041520185.1](https://www.ncbi.nlm.nih.gov/datasets/genome/GCA_041520185.1/) |
| LZB 065 | [SRX25793481](https://www.ncbi.nlm.nih.gov/sra/SRX25793481) | [GCA_041521055.1](https://www.ncbi.nlm.nih.gov/datasets/genome/GCA_041521055.1/) |

Local directory names include working labels such as `B26b` and `Pseudo`. They also distinguish sequencing lanes, as in `K11_L3` and `K11_L5`. Counting folders therefore gives a different result from counting published strains. The table follows the article and makes no inferred assignments for ambiguous labels.

## Repository guide

| Directory | What is preserved |
| --- | --- |
| [02_trimmed](02_trimmed/) | Eight trimming reports covering four pairs of read files |
| [03_spades](03_spades/) | SPAdes records grouped by sample and lane |
| [04_cleaning](04_cleaning/) | Assembly processing scripts and a [QUAST summary](04_cleaning/quast_results/results_2024_06_21_20_42_29/report.tsv) |
| [05_Bacillus_anthracis](05_Bacillus_anthracis/) | Archived directory with its own README under the original name |
| [06_Bacillus_velezensis](06_Bacillus_velezensis/) | Additional *Bacillus* records and directory notes |
| [07_unicycler](07_unicycler/) | Six assembly directories and the original runner script |
| [08_fastani](08_fastani/) | Average nucleotide identity (ANI) comparisons for [Bacillus](08_fastani/bacillus/) and [Pseudomonas](08_fastani/pseudomonas/) |
| [09_phame](09_phame/) | Phylogenomic records, including the [genome inventory](09_phame/01_genomes/genome_accessions.txt) and [FastTree and RAxML outputs](09_phame/03_workdir/results/trees/) |

The numbered folders preserve the history of the analysis. A species name in a directory title alone cannot establish the identity of a study strain. For a specific published assembly, cite its versioned GenBank accession.

## Associated publication

Emeka Chibuzor Okechukwu, Catherine Jimenez-Quiros, Ömür Baysal, Süreyya Kocamaz, Burhan Arıkan, Anne Webb, Thomas Wood, Sanu Arora, Claire Domoney, David J. Studholme, Mahmut Tör.

[Pea-Saving Partners: *Bacillus* and *Pseudomonas* Combat Downy Mildew in Pea Crops](https://doi.org/10.1111/ppa.70095). *Plant Pathology* **75**(1), e70095 (2026). First published online 16 November 2025.

## Related research

[The *Bacillus velezensis* EU07 genome resource](https://github.com/davidjstudholme/bacillus_eu07) documents a separate study of a plant growth-promoting bacterium.

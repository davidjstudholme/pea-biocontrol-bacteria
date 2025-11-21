### Download NCBI's datasets utility:
curl -o datasets 'https://ftp.ncbi.nlm.nih.gov/pub/datasets/command-line/v2/linux-amd64/datasets'
chmod u+x datasets

### Use NCBI's datasets utility to download the genome sequences, unzip them and make symlinks in curren directory:

./datasets download genome taxon "Bacillus amyloliquefaciens"  --include genome --filename amyloliquefaciens_genome_assemblies.zip

./datasets download genome taxon "Bacillus velezensis"  --include genome --filename velezensis_genome_assemblies.zip

./datasets download genome taxon "Bacillus siamensis"  --include genome --filename siamensis_genome_assemblies.zip

for i in *_genome_assemblies.zip; do echo $i; unzip $i; done

ln -s ncbi_dataset/data/GCA_*/*.fna  .
ln -s ../04_cleaning/K11_L*fna .


ls -1 GCA*.fna > ref_list.txt
ls -1 K11*.fna > query_list.txt

conda activate fastani_env

fastANI --ql query_list.txt --rl ref_list.txt -o K11-versus-all-strains.fastANI.out -t 6 --visualize --matrix


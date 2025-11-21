#!/usr/bin/perl

use strict;
use warnings ;
use Bio::SeqIO ;

my $min_coverage = 10;
my $min_length = 500;


my $sequence_file = shift or die "Usage: $0 <sequence file>\n" ;

my $inseq = Bio::SeqIO->new('-file' => "<$sequence_file",
			    '-format' => 'fasta' ) ;

while (my $seq_obj = $inseq->next_seq ) {
  
    my $id = $seq_obj->id ;
    my $seq = $seq_obj->seq ;
    my $desc = $seq_obj->description ;
    

    $seq =~ s/\"//g;
    $seq =~ s/(\S{80})/$1\n/gi;
    $seq =~ s/\s+$//;

    if ($id =~ m/NODE_\d+_length_(\d+)_cov_([\d\.]+)/) {
	my $length = $1;
	my $coverage = $2;

	if ($length >= $min_length and
	    $coverage >= $min_coverage) {
	    
	    warn "length=$length;\tcoverage=$coverage\n";
	    
	    print ">$id $desc\n$seq\n";
	    
	}
	
    }
}


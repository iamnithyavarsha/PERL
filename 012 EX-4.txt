print"Enter DNA sequence:";
$DNA=<>;
chomp($DNA);
$rev=reverse($DNA);
$rev=~tr/ATCGatcg/TAGCtagc/;
print"Reverse compliment:$rev\n";
$rna=$DNA;
$rna=~tr/Tt/Uu/;
print"RNA sequence:$rna\n";
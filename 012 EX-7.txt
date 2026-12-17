print"Enter first DNA sequence:";
$seq1=<>;
print"Enter Second DNA sequence:";
$seq2=<>;
chomp($seq1);
chomp($seq2);
$DNA=concatenate($seq1,$seq2);
print"concatenated DNA:$DNA\n";
$rna=dna_to_rna($DNA);
print"RNA sequence:$rna\n";
sub concatenate
{
$result=$_[0].$_[1];
return $result;
}
sub dna_to_rna
{
$seq=$_[0];
$seq=~tr/T/U/;
return $seq;
}

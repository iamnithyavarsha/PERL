print"Enter the file containing protein sequence:";
$filename=<STDIN>;
chomp($filename);
unless(open(filename,$filename))
{
die"ERROR:Cannot open file\n\n";
exit;
}
@prot=<filename>;
$protein=join("",@prot);
$protein=~tr/[a-z]/[A-Z]/;
$len=length($protein);
print"\n The sequence is \n $protein\n";
$count=0;
for($i=0;$i<=$len;$i++)
{
$cmp=substr($protein,$i,1);
if($cmp eq"V"||$cmp eq"L"||$cmp eq"I"||$cmp eq"M"||$cmp eq"F"||$cmp eq"F"||$cmp eq"W"||$cmp eq"C")
{
$count++;
}
}
$percent=($count/$len)*100;
print"\nTotal no.of amino acids in given sequence=$len\n\n";
print"Hydrophobic amino acids present in the sequence=$count\n\n";
print"Percent of hydrophobic amino acids in the sequence=$percent\n\n";


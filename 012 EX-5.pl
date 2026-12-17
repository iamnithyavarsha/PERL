print"Enter file containing sequence";
$file=<STDIN>;
chomp($filename);
unless(open(FILE,$filename))
{
die"ERROR:Cannot open file\n\n";
}
@tmp=<FILE>;
close(FILE);
$seq=join("",@tmp);
$seq=~tr/[a-z]/[A-Z]/;
print"\nEnter the MOTIF to find:";
$motif=<STDIN>;
chomp($motif);
$count=0;
while($seq=~/$motif/g)
{
$count++;
}
print"\nTotal Occurances of the motif($motif)in the sequence=$count\n";
exit;
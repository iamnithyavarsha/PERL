@tools=("blast","fasta","Clustal Omega");
print"Original array:@tools\n";
$len=(@tools);
print"Array length:$len\n";
@reversed=reverse(@tools);
print"Reversed array:@reversed\n";
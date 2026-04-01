#RPOZ PACB
rm gene_downstream_rpoZ_in_rpoZ_in_candy_3000bp.gff3.txt
for i in {1..2008}
do
#downstream=$(grep -E "contig_""$i"$'\t'.*"CDS" rpoZ_in_candy_3000bp.gff3 | head -n 1 | cut -f 4,7)
downstream=$(grep -E "contig_""$i"$'\t'.*"Bakta"$'\t'"region" rpoZ_in_candy_3000bp.gff3 -A 1 | tail -n 1 | cut -f 3,4,7)
echo Contig_"$i" $downstream >> gene_downstream_rpoZ_in_rpoZ_in_candy_3000bp.gff3.txt
done
scp derekls1@dardel.pdc.kth.se:/cfs/klemming/projects/supr/sphomics/Derek/GLMS_in_PACBIO/gene_downstream_rpoZ_in_rpoZ_in_candy_3000bp.gff3.txt /Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/PACB

#RPOZ GENOMES
cd /cfs/klemming/projects/supr/sphomics/Sequences/Annotation/BAKTA_annotations
rm gene_downstream_rpoZ_in_genomes.txt
for i in $(ls)
	do
	echo $i
	cd $i
	downstream1=$(grep -E "gene=rpoZ" <(cat "$i"*gff3) -B 1 | head -n 1 | cut -f 3,4,5,7)
	downstream2=$(grep -E "gene=rpoZ" <(cat "$i"*gff3) | cut -f 3,4,5,7)
	downstream3=$(grep -E "gene=rpoZ" <(cat "$i"*gff3) -A 1 | tail -n 1 | cut -f 3,4,5,7)
	cd /cfs/klemming/projects/supr/sphomics/Sequences/Annotation/BAKTA_annotations
	echo "$i" $downstream1 "above" >> gene_downstream_rpoZ_in_genomes.txt
	echo "$i" $downstream2 "rpoZ">> gene_downstream_rpoZ_in_genomes.txt
	echo "$i" $downstream3 "below" >> gene_downstream_rpoZ_in_genomes.txt
done
scp derekls1@dardel.pdc.kth.se:/cfs/klemming/projects/supr/sphomics/Sequences/Annotation/BAKTA_annotations/gene_downstream_rpoZ_in_genomes.txt /Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/PACB



#GLMS PACB
rm gene_downstream_glmS_in_glmS_in_candy_3000bp.gff3.txt
for i in {1..2027}
do
downstream=$(grep -E "contig_""$i"$'\t'.*"Bakta"$'\t'"region" glmsF_in_candy_3000.gff3 -A 1 | tail -n 1 | cut -f 3,4,7)
echo Contig_"$i" $downstream >> gene_downstream_glmS_in_glmS_in_candy_3000bp.gff3.txt
done
scp derekls1@dardel.pdc.kth.se:/cfs/klemming/projects/supr/sphomics/Derek/GLMS_in_PACBIO/gene_downstream_glmS_in_glmS_in_candy_3000bp.gff3.txt  /Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/PACB


#RPOZ GENOMES
cd /cfs/klemming/projects/supr/sphomics/Sequences/Annotation/BAKTA_annotations
rm gene_downstream_rpoZ_in_genomes.txt
dir=/cfs/klemming/projects/supr/sphomics/Sequences/Annotation/BAKTA_annotations/nonredundant
cd $dir
rm gene_downstream_rpoZ_in_genomes.txt
for i in $(ls)
	do
	echo $i
	#cd $i
	i2=$(sed "s/.gff3//g" <(echo $i)) 
	downstream1=$(grep -E "gene=rpoZ" <(cat "$i") -B 1 | head -n 1 | cut -f 3,4,5,7)
	downstream2=$(grep -E "gene=rpoZ" <(cat "$i") | cut -f 3,4,5,7)
	downstream3=$(grep -E "gene=rpoZ" <(cat "$i") -A 1 | tail -n 1 | cut -f 3,4,5,7)
	cd $dir
	echo "$i2" $downstream1 "above" >> gene_downstream_rpoZ_in_genomes.txt
	echo "$i2" $downstream2 "rpoZ">> gene_downstream_rpoZ_in_genomes.txt
	echo "$i2" $downstream3 "below" >> gene_downstream_rpoZ_in_genomes.txt
done
scp derekls1@dardel.pdc.kth.se:/cfs/klemming/projects/supr/sphomics/Sequences/Annotation/BAKTA_annotations/gene_downstream_rpoZ_in_genomes.txt /Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/PACB
scp derekls1@dardel.pdc.kth.se:/cfs/klemming/projects/supr/sphomics/Sequences/Annotation/BAKTA_annotations/nonredundant/gene_downstream_rpoZ_in_genomes.txt /Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/PACB



#GLMS GENOMES
cd /cfs/klemming/projects/supr/sphomics/Sequences/Annotation/BAKTA_annotations
dir=/cfs/klemming/projects/supr/sphomics/Sequences/Annotation/BAKTA_annotations/nonredundant
cd $dir
rm gene_downstream_glmS_in_genomes.txt
for i in $(ls)
	do
	echo $i
	#cd $i
	i2=$(sed "s/.gff3//g" <(echo $i)) 
	downstream1=$(grep -E "gene=glmS" <(cat "$i") -B 1 | head -n 1 | cut -f 3,4,5,7)
	downstream2=$(grep -E "gene=glmS" <(cat "$i") | cut -f 3,4,5,7)
	downstream3=$(grep -E "gene=glmS" <(cat "$i") -A 1 | tail -n 1 | cut -f 3,4,5,7)
	cd $dir
	echo "$i2" $downstream1 "above" >> gene_downstream_glmS_in_genomes.txt
	echo "$i2" $downstream2 "glmS">> gene_downstream_glmS_in_genomes.txt
	echo "$i2" $downstream3 "below" >> gene_downstream_glmS_in_genomes.txt
done
scp derekls1@dardel.pdc.kth.se:/cfs/klemming/projects/supr/sphomics/Sequences/Annotation/BAKTA_annotations/gene_downstream_glmS_in_genomes.txt /Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/PACB
scp derekls1@dardel.pdc.kth.se:/cfs/klemming/projects/supr/sphomics/Sequences/Annotation/BAKTA_annotations/nonredundant/gene_downstream_glmS_in_genomes.txt /Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/PACB


#PACB
TYPE="glmS"
if(TYPE=="rpoZ"){
	a=read.table("/Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/PACB/gene_downstream_rpoZ_in_rpoZ_in_candy_3000bp.gff3.txt", sep="\t", quote="")
}
if(TYPE=="glmS"){
	a=read.table("/Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/PACB/gene_downstream_glmS_in_glmS_in_candy_3000bp.gff3.txt", sep="\t", quote="")
}
collect=matrix(ncol=4, nrow=0)
for(i in 1:nrow(a)){
	if(a[i,4]=="-"){
		collect=rbind(collect,c(1, a[i,3], "A", a[i,2]))
	}
	if(a[i,4]=="+"){
		collect=rbind(collect,c(2, a[i,3], "B", a[i,2]))
	}
}
   
df <- data.frame(collect)
names(df)=c("x", "y", "direction", "type")
df$x=factor(df$x, levels=c(1, 2))
table(df$direction)
df$direction=factor(df$direction, levels=c("A", "B"))
if(TYPE=="glmS"){
	df$y=as.numeric(df$y)-76 #(the -76 is because the grep sequence used to search involves the final 76 bases of the glmS gene and we want distance from the stop codon, not distance from the start of the sequence
}
if(TYPE=="rpoZ"){
	df$y=as.numeric(df$y)-59 #(the -59 is because the grep sequence used to search involves the final 76 bases of the glmS gene and we want distance from the stop codon, not distance from the start of the sequence
}  #there are 39 bases from the end of the guide to the end of the gene. 
df2=df

df$x=rep(2, nrow(df))
	df$direction=gsub("A", "C", as.matrix(df$direction))
	df$direction[which(df$type!="CDS" & df$direction=="B")]<-"D"
	
	
df2$x=rep(1, nrow(df))
	df2$direction=gsub("B", "C", as.matrix(df2$direction))
	df2$direction[which(df2$type!="CDS" & df2$direction=="A")]<-"E"

df3=rbind(df, df2)
df3$x=factor(df3$x, levels=c(1, 2))
df3$direction=factor(df3$direction, levels=c("C", "A", "B", "D", "E"))

df3[which(df3$y<0),3]<-"E"
df3$y[which(df3$y<0)]<-0

df3=rbind(df3[df3$direction=="C",],df3[df3$direction=="D",], df3[df3$direction=="A",], df3[df3$direction=="B",] , df3[df3$direction=="E",])

good=length(which(df3$y>42 & df3$direction=="A" & df3$x==1))
all=length(which(df3$direction!="C" & df3$x==1))+length(which(df3$direction!="C" & df3$x==2)) 
good/all

library(ggplot2)
library(ggforce)

pdf("/Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/PACB/candycrush_glmS.pdf", width = 4, height = 4, useDingbats=FALSE) 
ggplot(df3, aes(x=x, y = y, color=direction)) +
scale_colour_manual(values = derek_palette, breaks = c("C", "A", "B", "D", "E")) + 
	geom_sina(data = df3, aes(group = x), alpha = .8, scale = "width", size=1) +   #.8 alpha for glmS
	scale_y_continuous(limits = c(-1, 1000), breaks = c(0, 250, 500, 750, 1000)) + 
	geom_hline(yintercept = 34, color = "blue", linetype = "dashed", linewidth = .5) +    #yintercept = 42 for rpoZ and 34 for glmS
    theme_classic()
dev.off()




#GENOMES

#these have no glmS
Z5U_19
This is from Z5U19
AGATCGTCAAGCATCTCGGCGAGGCGCCGGCGGCGCTCAACGCCGCGCTCGCCTATGACGAGGCGATCGCCGAGATGGCGGGCGTGATCGCGGGCGCGCGCGACGTGCTGTATCTCGGTCGCGGCACCGATTACCCGCTGGCGCTGGAAGGCGCGCTCAAGCTCAAGGAGATCAGCTACATCCACGCCGAGGGCTATGCCGCGGGCGAGATGAAACACGGCCCGATCGCGCTGATCGACGAGAATGTGCCGGTGATCGTGATCGCGCCGTCTGGCCCGCTGTTCGACAAGACGATCAGCAACATGCAGGAAGTGATGGCACGTGGCGGCAAGGTGGTGCTGATCAGCGACTATGACGGCATACAGGCTGCCGGCGATGGCTGCATCGCCACCATCACCATGCCCAAGGTTCACCCGCTGATCGCGCCACTGGTCTATGCCGTGCCAGTGCAGCTGCTGGCCTATCATGTTGCCGTCGCCAAGGGCACCGACGTCGATCAGCCGCGCAACCTCGCCAAGTCGGTCACTGTCGAATAGCA
MAGVIAGARDVLYLGRGTDYPLALEGALKLKEISYIHAEGYAAGEMKHGPIALIDENVPVIVIAPSGPLFDKTISNMQEVMARGGKVVLISDYDGIQAAGDGCIATITMPKVHPLIAPLVYAVPVQLLAYHVAVAKGTDVDQPRNLAKSVTVE
cp /cfs/klemming/projects/supr/sphomics/Sequences/Annotation/BAKTA_annotations/nonredundant/Z5U_19.gff3 /cfs/klemming/projects/supr/sphomics/Sequences/Annotation/BAKTA_annotations/Z5U_19

cd /cfs/klemming/projects/supr/sphomics/Sequences/Annotation/BAKTA_annotations/nonredundant
sed -i 's/PF01380\.27/PF01380\.27_glmS/g'  Z5U_19.gff3
sed -i 's/PF01380\.27_glmS/PF01380\.27_gene=glmS/g'  Z5U_19.gff3
grep "glmS" Z5U_19.gff3

cd /cfs/klemming/projects/supr/sphomics/Sequences/Annotation/BAKTA_annotations/nonredundant
sed -i 's/Glutamine--fructose-6-phosphate aminotransferase/Glutamine--fructose-6-phosphate aminotransferase_glmS/g'  Sph-ATUE_S330H113_draft*.gff3
sed -i 's/Glutamine--fructose-6-phosphate aminotransferase_glmS/Glutamine--fructose-6-phosphate aminotransferase_gene=glmS/g'  Sph-ATUE_S330H113_draft*.gff3

sed -i 's/Glutamine--fructose-6-phosphate aminotransferase/Glutamine--fructose-6-phosphate aminotransferase_glmS/g'  Sph-ATUE_S278H133_draft*.gff3
sed -i 's/Glutamine--fructose-6-phosphate aminotransferase_glmS/Glutamine--fructose-6-phosphate aminotransferase_gene=glmS/g'  Sph-ATUE_S278H133_draft*.gff3
grep "Glutamine--fructose-6-phosphate aminotransferase" Sph-ATUE_S278H133_draft*.gff3

sed -i 's/Glutamine--fructose-6-phosphate aminotransferase/Glutamine--fructose-6-phosphate aminotransferase_glmS/g'  Sph-ATUE_S202H133_draftAssembly.gff3
sed -i 's/Glutamine--fructose-6-phosphate aminotransferase_glmS/Glutamine--fructose-6-phosphate aminotransferase_gene=glmS/g'  Sph-ATUE_S202H133_draftAssembly.gff3
grep "Glutamine--fructose-6-phosphate aminotransferase" Sph-ATUE_S202H133_draftAssembly.gff3

sed -i 's/Glutamine--fructose-6-phosphate aminotransferase/Glutamine--fructose-6-phosphate aminotransferase_glmS/g' Sph-ATUE_S334H113_draftAssembly.gff3 
sed -i 's/Glutamine--fructose-6-phosphate aminotransferase_glmS/Glutamine--fructose-6-phosphate aminotransferase_gene=glmS/g'  Sph-ATUE_S334H113_draftAssembly.gff3 
grep "Glutamine--fructose-6-phosphate aminotransferase" Sph-ATUE_S334H113_draftAssembly.gff3  #maybe no attTn7 but has glmS


#this has more than one rpoZ??
Sph-ATUE_S154H113_draftAssembly CDS 63 407 - CDS 295124 295468 - rpoZ
first
>PDHGED_04424 DNA-directed RNA polymerase subunit omega
ATGGCGCGCGTCACTGTCGAGGATTGCGTCGACAAGATCCCGAACCGTTTCGATCTGGTCCTGCTCGCTGCACAGCGCGCGCGGCAGGTATCGGGCGGTGCCGAACTGACGATCGATCGCGATCGTGACAAGAACCCGGTCGTCGCGCTGCGCGAGATCGCCGAGGAGACCGTGCGTCCCAAGGACCTGCACGAATCGGTGGTGCAAAGCCTGCAGCGCGTGCAGATCGACGACGAGGAAGAGGCGGACGCGATCGGCAGCCTGGCCGCGTCGGCCGAGGCGCTGCGCCTCACCGCCGTCGCTCCGCCGCGCAACCAGAACCTTGGCGCCGACTACGACGGCTGA
>PDHGED_01744 DNA-directed RNA polymerase subunit omega
ATGGCACGCGTCACCGTCGAGGATTGCGTCGACAATATCCCCAACCGGTTCGACCTGGTGTTGTTCGCGGCGCAGCGTGCGCGCCATATCTCGGGCGGCGCCGAGCTGACGCTCGATCGCGACCGCGACAATAACCCGGTCGTCGCGCTTCGCGAGATCGCCGACGAGAACGTCAAGCCTGCGCACCTCAAGGAGCAGGTGATCCAGGGGCTGCAGAAGGTCCGCGTCGACGACGACGACGAGGTCGATGCGGTCGGCAGCTTGGCCGCTTCGGCTGAGGCACTGCGGCTTACCGCGGCTGCGCAGCCGCGGAACCAGAATCTCGGGGCTGATTACGAGGGTTGA

#These rpoZ drafts were at the end of the contig so unclear what is next
Sph-ATUE_S137H133_draftAssembly	CDS	3185	3529	+	rpoZ
Sph-ATUE_S137H133_draftAssembly	SeqR	contig_267	1	9441	below

Sph-ATUE_S199H113_draftAssembly	CDS	14839	15987	-	above
Sph-ATUE_S199H113_draftAssembly	CDS	16116	16460	+	rpoZ

Sph-ATUE_S205H133_draftAssembly	CDS	4854	5198	+	rpoZ
Sph-ATUE_S205H133_draftAssembly	SeqR	contig_108	1	13314	below

Sph-ATUE_S244H133_draftAssembly has a glmS with something else starting 100 bp inside the tail of glmS? unlikely
Sph-ATUE_S118H113_draftAssembly has an rpoZ with something else 154 bp inside the tail of rpoZ

#a=read.table("/Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/PACB/gene_downstream_glmS_in_genomes.txt", sep="\t", quote="")
#a=read.table("/Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/PACB/gene_downstream_rpoZ_in_genomes.txt", sep="\t", quote="")

a[,3]=as.numeric(as.matrix(a[,3]))
a[,4]=as.numeric(as.matrix(a[,4]))

#genome, distance to downstream object, A for convergent and B for same direction, and CDS or object type
collect=matrix(ncol=4, nrow=0)
for(i in which(a[,6]=="glmS"|a[,6]=="rpoZ")){
print(a[i,1])
	if(a[i,5]=="+"){
		if(a[i+1,5]=="-"){
			collect=rbind(collect,c(a[i,1], a[i+1,3]-a[i,4], "A", a[i+1,2]))
		}
		if(a[i+1,5]=="+"){
			collect=rbind(collect,c(a[i,1], a[i+1,3]-a[i,4], "B", a[i+1,2]))
		}
	}
   	if(a[i,5]=="-"){
		if(a[i-1,5]=="-"){
			collect=rbind(collect,c(a[i,1], a[i,3]-a[i-1,4], "B", a[i-1,2]))
		}
		if(a[i-1,5]=="+"){
			collect=rbind(collect,c(a[i,1], a[i,3]-a[i-1,4], "A", a[i-1,2]))
		}
	}
}
	
df <- data.frame(collect)
names(df)=c("sample", "y", "direction", "type")
table(df$direction)
df$direction=factor(df$direction, levels=c("A", "B"))
df$y=as.numeric(df$y)

df2=df

df$x=rep(2, nrow(df))
	df$direction=gsub("A", "C", as.matrix(df$direction))
	df$direction[which(df$type!="CDS" & df$direction=="B")]<-"D"
	
	
df2$x=rep(1, nrow(df))
	df2$direction=gsub("B", "C", as.matrix(df2$direction))
	df2$direction[which(df2$type!="CDS" & df2$direction=="A")]<-"E"

df3=rbind(df, df2)
df3$x=factor(df3$x, levels=c(1, 2))
df3$direction=factor(df3$direction, levels=c("C", "A", "B", "D", "E"))

df3[which(df3$y<0),3]<-"E"
df3$y[which(df3$y<0)]<-0

df3=rbind(df3[df3$direction=="C",],df3[df3$direction=="D",], df3[df3$direction=="A",], df3[df3$direction=="B",] , df3[df3$direction=="E",])

library(ggplot2)
library(ggforce)

good=length(which(df3$y>42 & df3$direction=="A" & df3$x==1))
all=length(which(df3$direction!="C" & df3$x==1))+length(which(df3$direction!="C" & df3$x==2)) 
good/all

derek_palette=c("white", "black", "red", "orange", "green")

pdf("/Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/PACB/genomes_glmS.pdf", width = 4, height = 4, useDingbats=FALSE) 
ggplot(df3, aes(x=x, y = y, color=direction)) +
scale_colour_manual(values = derek_palette, breaks = c("C", "A", "B", "D", "E")) + 
	geom_sina(data = df3, aes(group = x), alpha = .4, scale = "width", size=4) +   #.8 alpha for glmS
	scale_y_continuous(limits = c(-1, 1000), breaks = c(0, 250, 500, 750, 1000)) + 
	geom_hline(yintercept = 34, color = "blue", linetype = "dashed", linewidth = .5) +    #yintercept = 42 for rpoZ and 34 for glmS
    theme_classic()
dev.off()
  
  
  

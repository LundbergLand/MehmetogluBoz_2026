grep -Eo ".{200}.{200}.{50}TTACCGCGGCTGCTGGCACCTGCAGTA" /Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/publication/TnSeq/TnSeq_forwards.txt > /Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/publication/TnSeq/TnSeq_reverses_LONG.txt
grep -Eo "CGTATCGCCTCCCTCGCGCCATCAG.{200}.{200}.{50}" /Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/publication/TnSeq/TnSeq_forwards.txt > /Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/publication/TnSeq/TnSeq_forwards_LONG.txt

grep -E "TTACCGCGGCTGCTGGCACCT" /Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/publication/TnSeq/TnSeq_forwards.txt > /Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/publication/TnSeq/TnSeq_forwards2.txt 
grep -E "AGGTGCCAGCAGCCGCGGTAA" /Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/publication/TnSeq/TnSeq_reverses.txt > /Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/publication/TnSeq/TnSeq_reverses2.txt 




#shorter primer area
grep -Eo ".{25}.{200}GGCCATCCGTCAGGATGGC" /Users/dklu0001/Downloads/B7N6MQ_1_TsungTaEzgiMut2.fastq > /Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/publication/TnSeq/TnSeq2_reverses.txt
grep -Eo "GCCATCCTGACGGATGGCC.{200}.{25}" /Users/dklu0001/Downloads/B7N6MQ_1_TsungTaEzgiMut2.fastq > /Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/publication/TnSeq/TnSeq2_forwards.txt

#shorter primer area2
grep -Eo ".*ACGCAAAAA.*GCTTAGTTTGAT" /Users/dklu0001/Downloads/6PD3Z8_1_TsungTaEzgiMut3.fastq  > /Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/publication/TnSeq/TnSeq3_reverses.txt
grep -Eo "ATCAAACTAAGC.*TTTTTGCGT.*" /Users/dklu0001/Downloads/6PD3Z8_1_TsungTaEzgiMut3.fastq  > /Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/publication/TnSeq/TnSeq3_forwards.txt
 
#shorter primer area4
grep -Eo ".*ACGCAAAAA.*GCTTAGTTTGAT" /Users/dklu0001/Downloads/7LFT5L_1_Tsung-Ta_mutlib4.fastq  > /Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/publication/TnSeq/TnSeq4_reverses.txt
grep -Eo "ATCAAACTAAGC.*TTTTTGCGT.*" /Users/dklu0001/Downloads/7LFT5L_1_Tsung-Ta_mutlib4.fastq  > /Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/publication/TnSeq/TnSeq4_forwards.txt
 
#rpoZ pool
grep -Eo ".*ACGCAAAAA.*GCTTAGTTTGAT" /Users/dklu0001/Downloads/HPPFGG_fastq/HPPFGG_3_RpoZpool.fastq  > /Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/publication/TnSeq/rpoZpool_reverses.txt
grep -Eo "ATCAAACTAAGC.*TTTTTGCGT.*" /Users/dklu0001/Downloads/HPPFGG_fastq/HPPFGG_3_RpoZpool.fastq  > /Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/publication/TnSeq/rpoZpool_forwards.txt



grep -E "^@" /Users/dklu0001/Downloads/6PD3Z8_1_TsungTaEzgiMut3.fastq | wc -l
grep -E "^ACGGCATACGAGATTCGCCT" /Users/dklu0001/Downloads/6PD3Z8_1_TsungTaEzgiMut3.fastq | wc -l
grep -E "AGGCGAATCTCGTATGCCGTA$" /Users/dklu0001/Downloads/6PD3Z8_1_TsungTaEzgiMut3.fastq | wc -l
grep -E "^ACGGCATACGAGATTCGCCT.*AGGCGAATCTCGTATGCCGTA$" /Users/dklu0001/Downloads/6PD3Z8_1_TsungTaEzgiMut3.fastq | wc -l

grep -E "^GTCTCGTGGGCTCGGGCAGG" /Users/dklu0001/Downloads/6PD3Z8_1_TsungTaEzgiMut3.fastq | wc -l
grep -E "CCTGCCCGAGCCCACGAGACA$" /Users/dklu0001/Downloads/6PD3Z8_1_TsungTaEzgiMut3.fastq | wc -l
grep -E "^GTCTCGTGGGCTCGGGCAGG.*CCTGCCCGAGCCCACGAGACA$" /Users/dklu0001/Downloads/6PD3Z8_1_TsungTaEzgiMut3.fastq | wc -l


grep -Eo "^ACGGCATACGAGATTCGCCT.*CCTGCCCGAGCCCACGAGACA$" /Users/dklu0001/Downloads/6PD3Z8_1_TsungTaEzgiMut3.fastq > /Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/publication/TnSeq/TnSeq3_paired1.txt
grep -Eo "^GTCTCGTGGGCTCGGGCAGG.*AGGCGAATCTCGTATGCCGTA$" /Users/dklu0001/Downloads/6PD3Z8_1_TsungTaEzgiMut3.fastq > /Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/publication/TnSeq/TnSeq3_paired2.txt

awk '{ print length, $0 }' /Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/publication/TnSeq/TnSeq3_paired2.txt| sort -nr | cut -d' ' -f2- > /Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/publication/TnSeq/TnSeq3_paired2_sorted.txt



GTCTCGTGGGCTCGGGCAGGACGCCCGCCATAAACTGCCAGGC


/Users/dklu0001/Downloads/6PD3Z8_1_TsungTaEzgiMut3.fastq 


 

#' Reverse complement function
rc<-function(sequence, r=TRUE, c=TRUE){
	as.matrix(sequence)->sequence
	if(c==TRUE){
		tolower(sequence)->sequence
		gsub("a","T", sequence)->sequence
		gsub("c","G", sequence)->sequence
		gsub("g","C", sequence)->sequence
		gsub("t","A", sequence)->sequence
		gsub("u","U", sequence)->sequence
		gsub("r","Y", sequence)->sequence
		gsub("y","R", sequence)->sequence
		gsub("m","K", sequence)->sequence
		gsub("k","M", sequence)->sequence
		gsub("w","W", sequence)->sequence
		gsub("s","S", sequence)->sequence
		gsub("b","V", sequence)->sequence
		gsub("d","H", sequence)->sequence
		gsub("h","D", sequence)->sequence
		gsub("v","B", sequence)->sequence
		gsub("n","N", sequence)->sequence
	}
	if(r==TRUE){
		reverser<-function(sequence){
			strsplit(sequence,split="")[[1]]->sequence
			sequence[length(sequence):1]->sequence
			paste(sequence, collapse="", sep="")->sequence
			return(sequence)
		}
		apply(sequence, 1, reverser)->sequence
	}
	as.matrix(sequence)->sequence
	return(sequence)
}

F=read.table("/Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/publication/TnSeq/TnSeq_forwards2.txt", sep="\t")
R=read.table("/Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/publication/TnSeq/TnSeq_reverses2.txt", sep="\t")

F=read.table("/Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/publication/TnSeq/TnSeq2_forwards.txt", sep="\t")
R=read.table("/Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/publication/TnSeq/TnSeq2_reverses.txt", sep="\t")

F=read.table("/Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/publication/TnSeq/TnSeq3_forwards.txt", sep="\t")
R=read.table("/Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/publication/TnSeq/TnSeq3_reverses.txt", sep="\t")

F=read.table("/Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/publication/TnSeq/TnSeq4_forwards.txt", sep="\t")
R=read.table("/Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/publication/TnSeq/TnSeq4_reverses.txt", sep="\t")

#lorena1
F=read.table("/Users/dklu0001/Downloads/Sequencing_data_arrived/Lorena.B3_forwards.txt", sep="\t")
R=read.table("/Users/dklu0001/Downloads/Sequencing_data_arrived/Lorena.B3_reverses.txt", sep="\t")

F=read.table("/Users/dklu0001/Downloads/Sequencing_data_arrived/Sarfaraz.B3_forwards.txt", sep="\t")
R=read.table("/Users/dklu0001/Downloads/Sequencing_data_arrived/Sarfaraz.B3_reverses.txt", sep="\t")

#rpoZ pool
F=read.table("/Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/publication/TnSeq/rpoZpool_forwards.txt", sep="\t")
R=read.table("/Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/publication/TnSeq/rpoZpool_reverses.txt", sep="\t")



all=rbind(F, rc(R))

all=as.matrix(all)

grep("GTAGTACTATATGATT", all, value=TRUE)

 
#searches just after the priming site, then the bases immediately after the barcode, and finally the end of the transposon 
all=grep("GGATGGCCTTTTTGCGT................TTACCGCGGCTGCTGGCAC.*ACTTTATGGTTGCATCAACA", all, value=TRUE)
all2=grep("ATCAAACTAAGC.*TTTTTGCGT.*", all, value=TRUE)


#all2=grep(".*CTGTCTCTTATACACATCTCCGAGCCCACGAGACTAAGGCGAATCTCGTATGCCGT", all2, value=TRUE)
#all2=gsub("CTGTCTCTTATACACATCTCCGAGCCCACGAGACTAAGGCGAATCTCGTATGCCGT.*", "", all2)


#all2=grep(".*CTGTCTCTTATACACATCTCC", all2, value=TRUE)

## Sarfaraz B2 has this glmS seq in it... weird... CCCCGTTGGTTGCCGGCATCGAATTGGGGGGCACGAAGATCGTCT


#length cutoff to make sure we aren't looking at adapters in the "informative section"
all2=all2[which(nchar(all2)>450)]

a=gsub(".*GGATGGCCTTTTTGCGT", "", all2)
barcode=gsub("TTACCGCGGCTGCTGGCAC.*", "", a)

insertion_site=gsub(".*ACTTTATGGTTGCATCAACA", "", all2)
insertion_site=substr(insertion_site, 1, 50)

tab=cbind(barcode, insertion_site)
tab=tab[order(tab[,1]),]



5'   CGACAAGTACTTAAAT    3'

this=as.matrix(sort(as.matrix(tab[which(tab[,1]=="TTCTATTTTCGGGTCG"),2])))

length(grep("AGCTTTGCCGCATAGATGGTATGCAGCACCCGCCGGTCGGTTCGCGCCGG", this))


lengthg(grep("AGCTTTGCCGCATAGATGGTATGCAGCACCCGCCGGTCGGTTCGCGCCGG", tab[,2]))




grep("GTAAAGGTGGGATCGG", b)















#genome 1 FR1, median 180 - 36 - 74 = 84 (68 after gene end). but 51 bases before next gene which is fructkokinase. BC = 5' GTAGTACTATATGATT 3'
CTATCACGTCGCGGTAGCGAAGGGCACC GACGTCGACCAGCCGCGCAACCTCGCCAAATC GGTGACGGTAGAATAA GCGCGGGCCCCGCGCGATCGTTGCGCTGCTTTCATGGGATGGGATGACAGAATGGACCGTGTGCCCCCTGTTGATACAACCATAAAATGATAATTACACCCATA__AATATCACTTTATGGTTGCATCAACACCCCCGTTGGTTGCCGGCATCGAATTGGGGGGCACGAAGATCGTCTGCA

 [1,] "AATGGGCGCTGAGCGGGCACGACATGAGCGCGGACGTGACGCTCGACCCG"
 [2,] "AATGGGCGCTGAGCGGGTACGACATGAGCGCGGACGTGACGCTCGACCCG"
 [3,] "ACCCCCGTTGGTTGCCGGCATCGAATTGGGGGGCACGAAGATCGTCTGCA"
 [4,] "ACCCCCGTTGGTTGCCGGCATCGAATTGGGGGGCACGAAGATCGTCTGCA"
 [5,] "ACCCCCGTTGGTTGCCGGCATCGAATTGGGGGGCACGAAGATCGTCTGCA"
 [6,] "AGCTTTCATGGGATGGGATGACAGAATGGACCGTGTGCCCCCGTTGGTTG"
 [7,] "AGCTTTCATGGGATGGGATGACAGAATGGACCGTGTGCCCCCGTTTGTCG"
 [8,] "AGCTTTGCCGCATAGATGGTATGCAGCACCCGCCGGTCGGTTCGCGCCGG"
 [9,] "AGCTTTGCCGCATAGATGGTATGCAGCACCCGCCGGTCGGTTCGCGCCGG"


 grep "GCGCGGGCCCCGCGCGATCGTTGCGCTGCTTTCATGGGATGGGATGACAGAATGGACCGTGTGCCCCCTGTTGATACAACCATAAAATGATAATTACACCCATA" P44PPF_1_Ezgi_CRTI_GLMS_1.fastq
supported by 79 lines



CTATCACGTCGCGGTAGCGAAGGGCACCGACGTCGACCAGCCGCGCAACCTCGCCAAATCGGTGACGGTAGAATAA GCGCGGGCCCCGCGCGATCGTTGCGCTGCTTTCATGGGATGGGATGACAGAATGGACCGTGTGCCCCCTGTTGATACAACCATAAAATGATAATTACACCCATA__AATATCACTTTATGGTTGCATCAACACCCCCGTTGGTTGCCGGCATCGAATTGGGGGGCACGAAGATCGTCTGCA






















#MiSeq

"GTTAAGTTGCTGATTATAAATAATTATTAAATATCACTTTATGGTTGCATCAACAGTGGGGCAATGGCGGCATCTGGTCGTCGCCGTTGAACCGCGCGATCCAGGGCAGGACGTCCTGCGCTTCGAGCGGGCGGGCGAAGACATAGCCTTTGTGAATCGAGTATTTCAGCAAAACTACTGCAGGTGCCAGCAGCCGCGGTAACTTAAATTACAGTTTAACGCAAAAAGGCCATCCGTCAGGATGGCTTCTGAATTCGCTTAGTTCGATGCCTGGCAGTTTATGGCGGGCGTCCTGC"  
[2,] "ATATCAATATATGGTTGTTTTGTGGTTAAGTTGCTGATTATAAATAATTATTAAATATCACTTTATGGTTGCATCAACACCCCCGTTGGTTGCCGGCATCGAATTGGGGGGCACGAAGATCGTCTGCATCCTCGCGCGCGGACCGGACGTCAGCAAAACTACTGCAGGTGCCAGCAGCCGCGGTAAACGCATCATCGCCCAGACGCAAAAAGGCCATCCGTCCAAAAAGGCCATCCGTCAGGATGGCTTCTGAATTCGCTTAGTTTGATGCCTGGCAGTTTATGGCGGGCGTCCTGC" 
[3,] "TGAGATATCAATATATGGTTGTTTTGTGGTTAAGTTGCTGATTATAAATAATTATTAAATATCACTTTATGGTTGCATCAACAGTGGGGCAATGGCGGCATCTGGTCGTCGCCGTTGAACCGCGCGATCCAGGGCAGGACGTCCTGCGCTTTGTGAATCGAGTATTTCAGCAAAACTACTGCAGGTGCCAGCAGCCGCGGTAAATTTAAGTACTTGTCGACGCAAAAAGGCCATCCGTCAGGATGCCTTCTGAATTCGCTTAGTTTGATGCCTGGCAGTTTATGGCGGGCGTCCTGC" 
[4,] "AGATATCAATATATGGTTGTTTTGTGGTTAAGTTGCTGATTATAAATAATTATTAAATATACTTTATGGTTGCATCAACACCCCCGTTGGTTGCCGGCATCGAATTGGGGGGCACGAAGATCGTCTGCATCCTCGCGCGCGGACCGGACGTTTGTGAATCGAGTATTTCAGCAAAACTACTGCAGGTGCCAGCAGCCGCGGTAAAATCATATAGTACTACACGCAAAAAGGCCATCCGTCAGGATGGCTTCTGAATTCGCTTAGTTTGATGCCTGGCAGTTTATGGCGGGCGTCCTGC"
[5,] "AAGTTGCTGATTATAAATAATTATTAAATATCACTTTATGGTTGCATCAACACTGGCAGAGGATTTCTCGCTCTACCTGCACCACCCGACCGTCACCGATCCGAGCCTTGCGCCCGAGGGGCATTCGACCTTCTACGCGCTGGCCCCGGTTTTGTGAATCGAGTATTTCAGCAAAACTACTGCAGGTGCCAGCAGCCGCGGTAAATTTAAGTACTTGTCGACGCAAAAAGGCCATCCGTCAGGATGCCTTCTGAATTCGCTTAGTTTGATGCCTGGCAGTTTATGGCGGGCGTCCTGC"
[6,] "TGAGATATCAATATATGGTTGTTTTGTGGTTAAGTTGCTGATTATAAATAATTATTAAATATCACTTTATGGTTGCATCAACAATGGGCGCTGAGCGGGCACGACATGAGCGCGGACGTGACGCTCGACCCGGTGCTGCCCTTCTACTTTGTGAATCGAGTATTTCAGCAAAACTACTGCAGGTGCCAGCAGCCGCGGTAACAAACAAGTAATCAATACGCAAAAAGGCCATCCGTCAGGATGCCTTCTGAATTCGCTTAGTTTGATGCCTGGCAGTTTATGGCGGGCGTCCTGC" 


paste -d '' <(zcat /cfs/klemming/projects/supr/sphomics/Sequences/Open_Lab/20251216_SH00679_0010_ASC2131876-SC3/Analysis/1/Data/BCLConvert/fastq/E006_Tn06_S100_L001_R1_001.fastq.gz) <(zcat /cfs/klemming/projects/supr/sphomics/Sequences/Open_Lab/20251216_SH00679_0010_ASC2131876-SC3/Analysis/1/Data/BCLConvert/fastq/E006_Tn06_S100_L001_R2_001.fastq.gz) > /cfs/klemming/projects/supr/sphomics/Derek/TnSeq/ezgimuts_merged.fastq

#has a barcode
cat /cfs/klemming/projects/supr/sphomics/Derek/TnSeq/ezgimuts_merged.fastq | grep -E "GCCTTTTTGCGT................TTACCGCGGCTG" | wc -l

#first select sequences that have a barcode and that also have a transposon end
cat /cfs/klemming/projects/supr/sphomics/Derek/TnSeq/ezgimuts_merged.fastq | grep -E "GCCTTTTTGCGT................TTACCGCGGCTG.*TGTTGATGCAACC" > /cfs/klemming/projects/supr/sphomics/Derek/TnSeq/TnSeq_MiSeq.txt

#selects seqs with at least 25 bp in front of the transposon end in read 2 which means at least 50 informative bases are present.
grep -E ".{175,}TGTTGATGCAACC" /cfs/klemming/projects/supr/sphomics/Derek/TnSeq/TnSeq_MiSeq.txt > /cfs/klemming/projects/supr/sphomics/Derek/TnSeq/TnSeq_MiSeq2.txt

scp derekls1@dardel.pdc.kth.se:/cfs/klemming/projects/supr/sphomics/Derek/TnSeq/TnSeq_MiSeq2.txt  /Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/publication/TnSeq 

F=read.table("/Users/dklu0001/Documents/SLU/Projects/GLMS_tagging/publication/TnSeq/TnSeq_MiSeq2.txt", sep="\t")
all=as.matrix(F)

#searches just after the priming site, then the bases immediately after the barcode, and finally the end of the transposon 

a=gsub(".*GCCTTTTTGCGT", "", all)
barcode=gsub("TTACCGCGGCTG.*", "", a)

insertion_site=substr(all, 151, 290)
insertion_site=gsub("TGTTGATGCAACC.*", "", insertion_site)
insertion_site=rc(insertion_site)
insertion_site=substr(insertion_site, 1, 25)

tab=cbind(barcode, insertion_site)
tab=tab[order(tab[,1]),]

rm(counts)
counts=vector(length=4)
known_BC=c("CGACAAGTACTTAAAT","ATCTGTACTGTGTTAA","ATTGATTACTTGTTTG","CTGGGCGATGATGCGT","AATATCTATGTTCATT","GTAGTACTATATGATT", "TCGAGGAATGTCTTCT", "TAAACTGTAATTTAAG", "GTAAAGGTGGGATCGG", "TTCTATTTTCGGGTCG")
for(b in known_BC){
	best_hit=names(sort(table(tab[which(tab[,1]==b),2]), decreasing=TRUE)[1])
	ratio1=sort(table(tab[which(tab[,1]==b),2]), decreasing=TRUE)[1]/sum(sort(table(tab[which(tab[,1]==b),2]), decreasing=TRUE))
	ratio2=sort(table(tab[which(tab[,1]==b),2]), decreasing=TRUE)[1]/sort(table(tab[which(tab[,1]==b),2]), decreasing=TRUE)[2]
	counts=rbind(counts, c(b, best_hit, round(ratio1, 2), round(ratio2, 2)))
}


sort(table(tab[which(tab[,1]=="GTAGTACTATATGATT"),2]))




sort(table(tab[which(tab[,2]=="GCTTTCATGGGATGGGATGACAGAA"),1]))


plot(head(sort(table(tab[,2]), decreasing=TRUE), n=20))

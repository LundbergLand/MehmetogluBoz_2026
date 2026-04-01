interactive -A naiss2023-22-953

#Mash
cd $mash_directory

mkdir -p /proj/sphomics/Derek/MASH_sketches

mash_directory=/cfs/klemming/projects/supr/sphomics/Derek/MASH_sketches
cd $mash_directory

#now get all input files and run sketch module from Mash programme
#GERMANY
cd /proj/sphomics/Sequences/bacterial_genomes/Germany/Sphingomonas
for input in *fasta
do
echo $input
mash sketch -r -o $mash_directory/sketch_"$input" $input
done
#SWEDEN
cd /proj/sphomics/Sequences/bacterial_genomes/Sweden/
for input in *fna
do
echo $input
mash sketch -r -o $mash_directory/sketch_"$input" $input
done
#REFSEQ
cd /proj/sphomics/Sequences/bacterial_genomes/REFSEQ/
for input in *fna
do
echo $input
mash sketch -r -o $mash_directory/sketch_"$input" $input
done

mash sketch -r -o $mash_directory/genome5_contig1.fna $mash_directory/genome5_contig1.fna
mash sketch -r -o $mash_directory/genome5_contig2and3.fna $mash_directory/genome5_contig2and3.fna
mash sketch -r -o $mash_directory/2XCC5S_1_Ezgi_lastGenome.fna  $mash_directory/2XCC5S_1_Ezgi_lastGenome.fna 




#then get all msh files as an output and make lists from all msh files
ls *msh > list_of_all_sketches.txt

#then run all msh files with list_of_all_sketches.txt to get values from all genomes
for dist in *msh
do
  echo $dist
  mash dist -t $dist $(cat list_of_all_sketches.txt) > distmatrix_$dist.txt
done

#now copy all values in column2
for d in distmatrix*
do
echo "$d"
cat "$d" | cut -f2 > "$d"_column2
done

paste *column2 > fullmatrix.txt

#now clean unncessary files and mv all msh files into sketches folder
rm *column2
rm distmatrix*
#mkdir -p sketches
#mv list_of_all_sketches.txt sketches
#mv sketch_*.msh sketches


scp derekls@rackham.uppmax.uu.se:/proj/sphomics/Derek/MASH_sketches /Users/dklu0001/Documents/SLU/Projects/GENOME_TREE


scp /Users/dklu0001/Downloads/Ccrescentus.fasta derekls@rackham.uppmax.uu.se:/proj/sphomics/Derek/MASH_sketches 


scp derekls1@dardel.pdc.kth.se:/cfs/klemming/projects/supr/sphomics/Derek/MASH_sketches/sketches/fullmatrix.txt /Users/dklu0001/Documents/SLU/Projects


scp -r /Volumes/OpenLab/output/20251216_SH00679_0010_ASC2131876-SC3 derekls1@dardel.pdc.kth.se:/cfs/klemming/projects/supr/sphomics/Sequences/Open_Lab



#SWITCH TO R
	
library(RColorBrewer)
library(pheatmap)
library(viridis)
library(gplots)

matrixType="WGS"    #core or WGS 
otu99=FALSE
fake_core_pseudomonas=FALSE


date=format(Sys.Date(), format="%Y%m%d")

#Mash_Sphingomonas
#LOAD dist matrix
if(matrixType=="WGS"){ fullmatrix_Sph<-read.table(file="/Users/dklu0001/Documents/SLU/Projects/GENOME_TREE/fullmatrix.txt", sep="\t") }



as.matrix(fullmatrix_Sph)->fullmatrix_Sph

fullmatrix_Sph[,3:ncol(fullmatrix_Sph)]->fullmatrix_Sph

fullmatrix_Sph[1,]->samplenames_Sph
fullmatrix_Sph[2:nrow(fullmatrix_Sph),]->fullmatrix_Sph
apply(fullmatrix_Sph, 2, as.numeric)->fullmatrix_Sph
gsub("_draftAssembly.fasta", "", samplenames_Sph)->samplenames_Sph
gsub("_5contigs.fna", "", samplenames_Sph)->samplenames_Sph
gsub(".fna", "", samplenames_Sph)->samplenames_Sph
samplenames_Sph->colnames(fullmatrix_Sph)
samplenames_Sph->rownames(fullmatrix_Sph)
fullmatrix_Sph->reads


# Library
library(tidyverse)
library(dendextend)
  
# Clusterisation
distance=dist(reads, method = "euclidean") 
clusters=hclust(distance, method = "complete")
dend=as.dendrogram(clusters)
 
# Plot

  # Custom branches
dend=set(dend,"branches_col", "black")
dend=set(dend,"branches_lwd", 1)
dend=set(dend,"labels_col", "black")
dend=set(dend,"labels_cex", 0.15) 


labels_colors(dend)="black"

labels_colors(dend)[grep("F5B|Z5U|T8V", labels(dend))]="red"
labels_colors(dend)[grep("FR1|Ccrescentus", labels(dend))]="blue"




#COLOR GENOME NAME BY OTU IDENTITY
#LOAD CULTRE FASTA AND EXTRACT SPHINGO SEQS
culture_fasta=read.table("/Users/dklu0001/Documents/SLU/Projects/GENOME_TREE/all_cultured_16S_V3V4_only_20240126.fa")
as.matrix(culture_fasta)->culture_fasta

		culture_fasta[c(
			sort(c(grep("Sphingo", culture_fasta), (grep("Sphingo", culture_fasta)+1))),
			sort(c(grep("F5B|Z5U|T8V", culture_fasta), (grep("F5B|Z5U|T8V", culture_fasta)+1))),
			sort(c(grep("FR1|Ccrescentus", culture_fasta), (grep("FR1|Ccrescentus", culture_fasta)+1))),
			sort(c(grep("GCF_", culture_fasta), (grep("GCF_", culture_fasta)+1)))),]->Sphingo16S_culture
			
			split_FASTA(Sphingo16S_culture, add_integer_column=FALSE, leave_carrot=FALSE, reverse=FALSE)->Sphingo16S_table
			gsub("H133.Sphingo_16S", "H133" , Sphingo16S_table[,1])->Sphingo16S_table[,1]
			gsub("H113.Sphingo_16S", "H113" , Sphingo16S_table[,1])->Sphingo16S_table[,1]
			gsub("Sphingo", "" , Sphingo16S_table[,1])->Sphingo16S_table[,1]
			gsub("_16S", "" , Sphingo16S_table[,1])->Sphingo16S_table[,1]
			gsub("GCF_", "GCF" , Sphingo16S_table[,1])->Sphingo16S_table[,1]
			gsub("_.*", "" , Sphingo16S_table[,1])->Sphingo16S_table[,1]
			gsub("GCF", "GCF_" , Sphingo16S_table[,1])->Sphingo16S_table[,1]
	
	print(length(core$tip.label))
	
	if(otu99==TRUE){
		culture_fasta[c(
			sort(c(grep("S.*H.*", culture_fasta), (grep("S.*H.*", culture_fasta)+1))),
			sort(c(grep("GCF_", culture_fasta), (grep("GCF_", culture_fasta)+1)))),]->Sphingo16S_culture
			split_FASTA(Sphingo16S_culture, add_integer_column=FALSE, leave_carrot=FALSE, reverse=FALSE)->Sphingo16S_table
				SphingoASV1="TGGGGAATATTGGACAATGGGCGAAAGCCTGATCCAGCAATGCCGCGTGAGTGATGAAGGCCTTAGGGTTGTAAAGCTCTTTTACCCGGGATGATAATGACAGTACCGGGAGAATAAGCTCCGGCTAACTCCGTGCCAGCAGCCGCGGTAATACGGAGGGAGCTAGCGTTATTCGGAATTACTGGGCGTAAAGCGCACGTAGGCGGCTTTGTAAGTAAGAGGTGAAAGCCCAGAGCTCAACTCTGGAATTGCCTTTTAGACTGCATCGCTTGAATCATGGAGAGGTCAGTGGAATTCCGAGTGTAGAGGTGAAATTCGTAGATATTCGGAAGAACACCAGTGGCGAAGGCGGCTGACTGGACATGTATTGACGCTGAGGTGCGAAAGCGTGGGGAGCAAACAGG"
			#subset the full culture fasta of 16S by only those sharing hte V3V4 ASV1 sequence
			Sphingo16S_table[grep(SphingoASV1, Sphingo16S_table[,2]),]->Sphingo16S_table
	}
	
	print(length(core$tip.label))
	#Turn tip labels into the actual V3V4 ASV sequences
	#make temp core$tip.label that renames the nanopore seqs
	gsub("Sph.*_S", "S", core$tip.label)->tmp.tip.label
	gsub("_nanopore.*", "", tmp.tip.label)->tmp.tip.label
	Sphingo16S_table[match(tmp.tip.label, Sphingo16S_table[,1]),2]->associated_seqs_of_rownames
}










pdf(file=paste("/Users/dklu0001/Documents/SLU/Projects/GENOME_TREE/MASHtree_", date, ".pdf", sep="", collapse=""), width = 3, height = 15, useDingbats=FALSE)
    par(mar=c(3,3,3,3))  # Increase bottom margin to have the complete label
    plot(dend, horiz=TRUE)
dev.off()























#USES A PREVIOUSLY DEFINED CORE TREE TO SELECT WHICH ONES TO SHOW
#Here, must subset for ASV1. Run "vis_panXoutput_core_genome_tree.R" with SphASV1 as base folder
gsub("GCF_", "GCF@", colnames(reads))->readsMatcher
gsub("_S", "@S", readsMatcher)->readsMatcher
gsub("_.*", "", readsMatcher)->readsMatcher
gsub("-S", "@S", core$tip.label)->coretipMatcher
gsub("GCF_", "GCF@", coretipMatcher)->coretipMatcher
gsub("_.*", "", coretipMatcher)->coretipMatcher
gsub("GCF@000971055.*", "GCF@000971055", coretipMatcher)->coretipMatcher
gsub("GCF@000971055.*", "GCF@000971055", readsMatcher)->readsMatcher
match(coretipMatcher, readsMatcher)->reads_subset
reads[reads_subset,reads_subset]->reads

#convert to ANI-like similarity
100*(1-reads)->reads

		
pal1 <- c(colorRampPalette(c("black","#27004E", "#340069","#6A1B9A", "#CB018E", "#EB6E99", "#FFBC7A", "#FFFFFF"))(n=9))
	#pal1.1[length(pal1.1):1]->pal1

if(genus=="Sphingomonas"){
pdf(file=paste("/Users/dlundberg/Documents/abt6/Pratchaya/PanX/Sphingo_runs/Sph_busco85_wONT_lessREFSEQ_noIBVSS/MASH_ASV1_heatmap_LEGEND", date, ".pdf", sep="", collapse=""), width = 3, height = 3, useDingbats=FALSE)
image(1:length(pal1), 1, as.matrix(1:length(pal1)), 
      col=pal1, xlab="", ylab = "", xaxt = "n", yaxt = "n", bty = "n")
dev.off()
pdf(file=paste("/Users/dlundberg/Documents/abt6/Pratchaya/PanX/Sphingo_runs/Sph_busco85_wONT_lessREFSEQ_noIBVSS/MASH_ASV1_heatmap", date, ".pdf", sep="", collapse=""), width = 3, height = 3, useDingbats=FALSE)
heatmap.2(reads, density.info = "none",
                    trace = "none", dendrogram="none",
                    col = pal1, Colv=FALSE, Rowv=FALSE, key=FALSE, 
                    key.title = NA, key.xlab = NA, sepcolor=NA,
                    breaks = c(80, 82.5, 85, 87.5, 90, 92.5, 95, 97.5, 99.9, 100),
                    labCol = F, labRow=F, sepwidth=c(0,0))
dev.off()
}    
 
if(genus=="Pseudomonas"){   
pdf(file=paste("/Users/dlundberg/Documents/abt6/Pratchaya/PanX/Pseudo_runs/Pseudo_ASV1/MASH_ASV1_heatmap", date, ".pdf", sep="", collapse=""), width = 3, height = 3, useDingbats=FALSE)
heatmap.2(reads, density.info = "none",
                    trace = "none", dendrogram="none",
                    col = pal1, Colv=FALSE, Rowv=FALSE, key=FALSE, 
                    key.title = NA, key.xlab = NA, sepcolor=NA,
                    breaks = c(80, 82.5, 85, 87.5, 90, 92.5, 95, 97.5, 99.9, 100),
                    labCol = F, labRow=F, sepwidth=c(0,0))
dev.off() 
}         
                
    
    
#compare intra-vs-inter species ANI
#LOAD METADATA
metadata=read.table(file="/Users/dlundberg/Documents/abt6/Pratchaya/Single_genomes/core_genome_tree_metadata.txt", comment.char="", quote = "")
as.matrix(metadata[1,])->names(metadata)
metadata[2:nrow(metadata),]->metadata


gsub("GCF_", "GCF@", colnames(reads))->readsMatcher
gsub(".*_S", "S", readsMatcher)->readsMatcher
gsub("_.*", "", readsMatcher)->readsMatcher
gsub("GCF@000971055.*", "GCF@000971055", readsMatcher)->readsMatcher
gsub("GCF_", "GCF@", metadata$SeqID)->metadataMatcher
gsub("_.*", "", metadataMatcher)->metadataMatcher
gsub("GCF@000971055.*", "GCF@000971055", metadataMatcher)->metadataMatcher
as.matrix(metadata$host_species[match(readsMatcher,metadataMatcher)])->reads_plantlabels
as.matrix(metadata$plantID[match(readsMatcher,metadataMatcher)])->reads_samplelabels
cbind(readsMatcher, reads_plantlabels, reads_samplelabels)->reads_key
	AthalianaANI=reads[which(reads_plantlabels=="Athaliana"),which(reads_plantlabels=="Athaliana")]
    	#the below gets rid of duplicate calcualtions because its a square matrix against itself
    	for(r in 1:nrow(AthalianaANI)){
    		AthalianaANI[r,r:ncol(AthalianaANI)]<-NA
    	}
    NotAthalianaANI=reads[which(reads_plantlabels=="Athaliana"),which(reads_plantlabels!="Athaliana")]                
    as.data.frame(rbind(
				cbind(rep("AthalianaANI", length(as.vector(AthalianaANI))), as.vector(AthalianaANI)),
				cbind(rep("NotAthalianaANI", length(as.vector(NotAthalianaANI))), as.vector(NotAthalianaANI))
				))->histANI
				
				as.numeric(as.character(histANI[,2]))->histANI[,2]
				histANI[,1]=factor(histANI[,1], levels=c("AthalianaANI", "NotAthalianaANI"))	
#75 athalianas from H133 vs. 71 non athalianas from H133
#de2e26	#000000	#000000
DerekColors=c("#A9CF38","#6050A1")
#WG MASH

mean(NotAthalianaANI)
mean(sort(AthalianaANI))
median(NotAthalianaANI)
median(sort(AthalianaANI))
t.test(sort(AthalianaANI), sort(NotAthalianaANI), alternative="greater")
wilcox.test(sort(AthalianaANI), sort(NotAthalianaANI), alternative="greater")

if(genus=="Pseudomonas"){
	pdf(file=paste("/Users/dlundberg/Documents/abt6/Pratchaya/PanX/Pseudo_runs/Pseudo_ASV1/MASH_ASV1_Athaliana_V_Not_density_", date, ".pdf", sep="", collapse=""), width = 5, height = 2.5, useDingbats=FALSE)
	limits=c(96, 100)
}
if(genus=="Sphingomonas"){
	pdf(file=paste("/Users/dlundberg/Documents/abt6/Pratchaya/PanX/Sphingo_runs/Sph_busco85_wONT_lessREFSEQ_noIBVSS/MASH_ASV1_Athaliana_V_Not_density", date, ".pdf", sep="", collapse=""), width = 5, height = 2.5, useDingbats=FALSE)
	limits=c(80, 100)
}
ggplot(histANI, aes(x=histANI[,2], fill=histANI[,1], color=histANI[,1])) +  
 	geom_density(alpha=.2, adjust=.25) + 
 	theme_classic() + 
	theme(axis.text.x = element_text(size=15),axis.text.y = element_text(size=15)) + 
	theme(axis.line = element_line(colour = "black", size = .15), axis.ticks = element_line(colour = "black", size = .15))+
	scale_color_manual(values=DerekColors) + scale_fill_manual(values=DerekColors) + 
	#scale_y_continuous(breaks = c(0, 2.5, 5), labels = c(0, 2.5, 5), limits = c(0,7)) + 
	scale_x_continuous(limits = limits) + 
	theme(axis.text.x = element_text(size=15, color="black"),axis.text.y = element_text(size=15, color="black")) + 
	theme(axis.line = element_line(color = "black", size = .15), axis.ticks = element_line(color = "black", size = .15))
dev.off()





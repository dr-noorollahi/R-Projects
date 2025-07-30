library(stringr)  # For string manipulation and splitting

________________________________________
### Subsetting Up-Regulated Genes
________________________________________        
# Filter genes with logFC > 2 and adjusted P-value < 0.05
up <- subset(GSE37364, logFC > 2 & adj.P.Val < 0.05)

# Extract the first gene symbol from each entry (split by "///") and get unique gene symbols
up.genes <- unique(str_split(up$Gene.symbol, "///", simplify = TRUE)[, 1])

# Save the up-regulated genes to a text file
write.table(up.genes, "GSE37364_up.txt", col.names = FALSE, row.names = FALSE, sep = "\t", quote = FALSE)

________________________________________
### Subsetting Down-Regulated Genes
________________________________________        
    
# Filter genes with logFC < -2 and adjusted P-value < 0.05
down <- subset(GSE37364, logFC < -2 & adj.P.Val < 0.05)

# Extract the first gene symbol from each entry (split by "///") and get unique gene symbols
down.genes <- unique(str_split(down$Gene.symbol, "///", simplify = TRUE)[, 1])

# Save the down-regulated genes to a text file
write.table(down.genes, "GSE37364_down.txt", col.names = FALSE, row.names = FALSE, sep = "\t", quote = FALSE)
    
________________________________________
Summary of Functionality
1.	Library Used:
o	stringr for splitting gene symbols into distinct components.
2.	Up-Regulated Genes:
o	Subset genes with logFC > 2 and adj.P.Val < 0.05.
o	Split gene symbols to extract the first component.
o	Save results as GSE37364_up.txt.
3.	Down-Regulated Genes:
o	Subset genes with logFC < -2 and adj.P.Val < 0.05.
o	Split gene symbols to extract the first component.
o	Save results as GSE37364_down.txt.

This code efficiently extracts and saves the gene symbols for up-regulated and down-regulated genes based on specified thresholds.

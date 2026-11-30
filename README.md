# How Should Conservation Funds Be Allocated?

## A critical evaluation of species-based prioritisation approaches

This repository accompanies the project **“How Should Conservation Funds Be Allocated? A Critical Evaluation of Species-Based Prioritization Approaches”** by **Markéta Šimková**.

The project evaluates how species-based conservation strategies can be used to prioritise limited conservation resources. It compares traditional **surrogate-species approaches**—including keystone, umbrella, and flagship species—with more data-driven **evolutionary and phylogenetic approaches**, particularly Phylogenetic Diversity (PD), EDGE, and EDGE2.

The repository also contains the data and code used to reproduce the graph showing the distribution of conservation funding across taxonomic groups.

## Research question

How effectively can species-based prioritisation approaches guide conservation funding, and what are the strengths and limitations of surrogate-species, evolutionary, and phylogenetic strategies?

## Main themes

- The practical value of keystone, umbrella, and flagship species
- The influence of charisma and public appeal on conservation funding
- The use of Phylogenetic Diversity to represent evolutionary history
- EDGE and EDGE2 as approaches combining evolutionary distinctiveness with extinction risk
- Biases caused by uneven data coverage across taxonomic groups
- The relationship between scientific objectivity, public engagement, and conservation effectiveness
- The importance of combining different prioritisation approaches rather than relying on a single metric

## Key conclusions

The project argues that surrogate-species approaches can generate substantial public support, funding, and political attention. However, their wider biodiversity benefits are not always empirically demonstrated, and conservation centred on charismatic species may underrepresent less visible taxa such as invertebrates, fungi, and plants.

Evolutionary and phylogenetic approaches provide a more explicit and quantitative basis for prioritisation. PD captures evolutionary history and can provide information relevant to ecosystem functioning, while EDGE and EDGE2 combine evolutionary distinctiveness with extinction risk. Nevertheless, these approaches remain dependent on the quality and coverage of phylogenetic and extinction-risk data.

A more effective and equitable allocation of conservation funds may therefore require a combined approach: scientific prioritisation based on evolutionary and ecological value, supported by the public engagement and fundraising potential of carefully selected flagship species.

## Funding allocation figure

The repository includes the data and code used to reproduce the funding-allocation graph. The figure presents total conservation funding across taxonomic groups between **1992 and 2016**, measured in millions of US dollars.

The graph illustrates an uneven distribution of funding, with mammals and birds receiving substantially more funding than several less charismatic groups, including fungi and algae. This pattern provides context for the discussion of charisma, taxonomic bias, and fairness in conservation prioritisation.


![Conservation funding by taxonomic group](graph_money_allocation.png)

*Figure 1. Total conservation funding by taxonomic group, 1992–2016.*

## Repository contents

The repository contains the written project, the funding dataset, the R script used to create the graph, and an additional dataset containing taxonomic-group information.

```text
.
├── README.md
├── TD_simkova_conservation.pdf
├── fundingdata.xlsx
├── broad_taxonomic_group_species...  # Taxonomic-group species dataset
└── taxonomicfunding.R               # R script for reproducing the graph
```

The filenames displayed by GitHub may be shortened where they are too long. The full filename can be viewed by selecting the file in the repository.

## Reproducing the graph

### Requirements

The graph was created in **R**. The script may require the following packages, depending on the functions used:

```r
install.packages(c("readxl", "ggplot2", "dplyr"))
```

### Instructions

1. Download or clone this repository.
2. Open the repository folder in RStudio.
3. Open `taxonomicfunding.R`.
4. Confirm that the filenames in the script match the uploaded Excel files:
   - `fundingdata.xlsx`
   - the broad taxonomic-group species dataset
5. Set the working directory to the repository folder, or update the file paths in the script.
6. Run the script to import, process, and visualise the funding data.

To run the script from a terminal, use:

```bash
Rscript taxonomicfunding.R
```

The script generates the graph showing total conservation funding by taxonomic group. If you want the output figure to be saved automatically, add a `ggsave()` command to the end of the script, for example:

```r
ggsave("taxonomic_funding_graph.png", width = 8, height = 5, dpi = 300)
```

## Data

The funding dataset records conservation spending by taxonomic group over the period 1992–2016. Values are reported in millions of US dollars.

Please consult the original data source and the accompanying manuscript for the precise definitions, inclusion criteria, and processing steps used to prepare the dataset. The data should not be interpreted as a complete measure of all global conservation expenditure: differences in reporting, taxonomic coverage, and data availability may influence the observed pattern.

## Scope and limitations

This project is a critical literature-based evaluation rather than a global cost-effectiveness analysis. Its conclusions should therefore be interpreted in light of several limitations:

- The effectiveness of a conservation strategy depends on the ecological and institutional context in which it is applied.
- Funding totals do not directly measure conservation outcomes or biodiversity gains.
- Taxonomic groups are unevenly represented in global biodiversity and extinction-risk datasets.
- Phylogenetic approaches depend on the completeness and reliability of phylogenetic trees.
- EDGE and EDGE2 scores depend partly on the quality and availability of IUCN Red List assessments.
- Public support and fundraising are important practical considerations but do not, by themselves, establish ecological effectiveness.

## Reproducibility note

The figure and analysis should be treated as reproducible only when the same dataset, data-cleaning decisions, software environment, and plotting parameters are used. If the dataset or code is updated, document the changes in the repository history and update this README accordingly.

## References

The written project contains the full reference list. Key sources discussed in the project include:

- Faith, D. P. (1992). Conservation evaluation and phylogenetic diversity. *Biological Conservation*, 61(1), 1–10.
- Isaac, N. J. B., et al. (2007). Mammals on the EDGE: Conservation priorities based on threat and phylogeny. *PLoS ONE*, 2(3), e296.
- Gumbs, R., et al. (2023). The EDGE2 protocol: Improving the prioritisation of Evolutionarily Distinct and Globally Endangered species for practical conservation action. *PLoS Biology*, 21(2), e3001991.
- Simberloff, D. (1998). Flagships, umbrellas, and keystones: Is single-species management passé in the landscape era? *Biological Conservation*, 83(3), 247–257.
- Waldron, A., et al. (2017). Reductions in global biodiversity loss predicted from conservation spending. *Nature*, 551, 364–367.

See the manuscript for the complete bibliography and source details.

## Author

**Markéta Šimková**

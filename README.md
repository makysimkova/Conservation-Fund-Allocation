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


## Repository contents

Update the filenames below if your local filenames differ:

```text
.
├── README.md
├── data/
│   └── conservation_funding.csv
├── code/
│   └── money_allocation_graph.R
├── figures/
│   └── money_allocation_graph.png
└── manuscript/
    └── conservation_prioritisation.pdf

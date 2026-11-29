library(ggplot2)
library(dplyr)
library(tidyr)

# Manually create the data frame
data <- data.frame(
  TaxonomicGroup = c("Algae", "Fungi", "Invertebrates", "Plants", "Vertebrates", "Multiple taxa"),
  Projects = c(13, 54, 818, 1209, 12194, 278),
  Funding = c(1.3, 3.2, 129.6, 129.1, 1627, 73.3)
)

# Plot: Number of Projects per Taxonomic Group
ggplot(taxafunding, aes(x = reorder(TaxonomicGroup, -Projects), y = Projects, fill = TaxonomicGroup)) +
  geom_bar(stat = "identity") +
  labs(title = "Number of Projects by Taxonomic Group",
       x = "Taxonomic Group",
       y = "Number of Projects") +
  theme_minimal() +
  theme(legend.position = "none")

library(ggplot2)
library(readr)
library(ggtext)
library(dplyr)
library(scales)

# Read in the data (update path as needed)
funding <- taxafunding # Replace with actual file name if needed
install.packages(c("ggplot2", "readr", "ggtext", "dplyr", "scales"))
# Add icons or emojis representing each group (customizable)
funding <- funding %>% 
  filter(Taxonomic.Group != "Unclassified") %>%
  mutate(
    Icon = case_when(
      Taxonomic.Group == "Mammals" ~ "🐘 Mammals",
      Taxonomic.Group == "Birds" ~ "🦉 Birds",
      Taxonomic.Group == "Reptiles" ~ "🦎 Reptiles",
      Taxonomic.Group == "Amphibians" ~ "🐸 Amphibians",
      Taxonomic.Group == "Fishes" ~ "🐟 Fishes",
      Taxonomic.Group == "Arthropods" ~ "🦋 Arthropods",
      Taxonomic.Group == "Plants" ~ "🌿 Plants",
      Taxonomic.Group == "Fungi" ~ "🍄 Fungi",
      Taxonomic.Group == "Algae" ~ "🪸 Algae",
      Taxonomic.Group == "Other invertebrates" ~ "🐚 Other Invertebrates",
      TRUE ~ Taxonomic.Group
    )
  )

# Create the plot
ggplot(funding, aes(x = reorder(Icon, -Total.Funding..USD.), y = Total.Funding..USD.)) +
  geom_col(fill = "#3B9AB2") +
  scale_y_continuous(labels = scales::dollar_format(scale = 1e-6, suffix = "M")) +
  labs(
    title = "Total Conservation Funding by Taxonomic Group",
    x = "Taxonomic Group",
    y = "Total Funding (USD Millions)"
  ) +
  theme_minimal(base_size = 14) +
  theme(
    axis.text.x = ggtext::element_markdown(angle = 45, hjust = 1),
    plot.title = element_text(face = "bold")
  )
library(ggplot2)
library(dplyr)
library(scales)

# Prepare data
funding <- funding %>% 
  filter(Taxonomic.Group != "Unclassified") %>%
  mutate(
    Label = case_when(
      Taxonomic.Group == "Mammals" ~ "Mammals",
      Taxonomic.Group == "Birds" ~ "Birds",
      Taxonomic.Group == "Reptiles" ~ "Reptiles",
      Taxonomic.Group == "Amphibians" ~ "Amphibians",
      Taxonomic.Group == "Fishes" ~ "Fishes",
      Taxonomic.Group == "Arthropods" ~ "Arthropods",
      Taxonomic.Group == "Plants" ~ "Plants",
      Taxonomic.Group == "Fungi" ~ "Fungi",
      Taxonomic.Group == "Algae" ~ "Algae",
      Taxonomic.Group == "Other invertebrates" ~ "Other Invertebrates",
      TRUE ~ Taxonomic.Group
    )
  )

# Plot without emojis
ggplot(funding, aes(x = reorder(Label, -Total.Funding..USD.), y = Total.Funding..USD.)) +
  geom_col(fill = "#3B9AB2") +
  scale_y_continuous(labels = dollar_format(scale = 1e-6, suffix = "M")) +
  labs(
    title = "Total Conservation Funding by Taxonomic Group",
    x = "Taxonomic Group",
    y = "Total Funding (USD Millions)"
  ) +
  theme_minimal(base_size = 14) +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    plot.title = element_text(face = "bold")
  )




library(ggplot2)
library(dplyr)
library(scales)

# Prepare data
funding <- funding %>% 
  filter(Taxonomic.Group != "Unclassified") %>%
  mutate(
    Label = case_when(
      Taxonomic.Group == "Mammals" ~ "Mammals",
      Taxonomic.Group == "Birds" ~ "Birds",
      Taxonomic.Group == "Reptiles" ~ "Reptiles",
      Taxonomic.Group == "Amphibians" ~ "Amphibians",
      Taxonomic.Group == "Fishes" ~ "Fishes",
      Taxonomic.Group == "Arthropods" ~ "Arthropods",
      Taxonomic.Group == "Plants" ~ "Plants",
      Taxonomic.Group == "Fungi" ~ "Fungi",
      Taxonomic.Group == "Algae" ~ "Algae",
      Taxonomic.Group == "Other invertebrates" ~ "Other Invertebrates",
      TRUE ~ Taxonomic.Group
    )
  )

# Custom color palette
taxa_colors <- c(
  "Mammals" = "#FF6F61",
  "Birds" = "#6B5B95",
  "Reptiles" = "#88B04B",
  "Amphibians" = "#F7CAC9",
  "Fishes" = "#92A8D1",
  "Arthropods" = "#955251",
  "Plants" = "#B5E7A0",
  "Fungi" = "#D6AEDD",
  "Algae" = "#45B8AC",
  "Other Invertebrates" = "#FFB347"
)

# Plot
ggplot(funding, aes(x = reorder(Label, -Total.Funding..USD.), y = Total.Funding..USD., fill = Label)) +
  geom_col() +
  scale_fill_manual(values = taxa_colors) +
  scale_y_continuous(labels = function(x) x / 1e6) +  # No $ sign, in millions
  labs(
    x = "Taxonomic Group",
    y = "Funding (Millions USD)"
  ) +
  theme_minimal(base_size = 14) +
  theme(
    legend.position = "none",
    axis.text.x = element_text(angle = 45, hjust = 1),
    panel.grid.major = element_blank(),
    panel.grid.minor = element_blank(),
    plot.title = element_blank()
  )


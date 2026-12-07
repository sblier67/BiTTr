# Making map for presentation
# Siena Blier
# 2026-11-25

# Map for report ----------------------------------------------------------

library(mapview)
library(dplyr)
library(tidyr)
library(sf)

aru.data <-read.csv("00_rawdata/TPI_aru-deployment.csv") %>% as.data.frame() %>% 
  select(ARU.ID, Coordinates, Planting.Type) %>% 
  tidyr::separate(Coordinates, into = c("Latitude", "Longitude"), 
                  sep = ",")

str(aru.data)

# Fix some ARU.ID values
aru.data.1 <- aru.data

unique(aru.data.1$ARU.ID)

aru.data.1$ARU.ID[(aru.data$ARU.ID == "Formerly UDEM-2, now UDEM-1")] <- "UDEM-1"
aru.data.1$ARU.ID[(aru.data$ARU.ID == "Formerly HRDP-2, now HRDP-1")] <- "HRDP-1"
aru.data.1$ARU.ID[(aru.data$ARU.ID == "Formerly UDEM-1, now UDEM-2")] <- "UDEM-2"
aru.data.1$ARU.ID[(aru.data$ARU.ID == "Formerly HRDP-1, now HRDP-2")] <- "HRDP-2"

unique(aru.data.1$ARU.ID) # check

# Fix the treatment names
aru.data.1$Planting.Type[(aru.data.1$Planting.Type == "Soverdi")] <- "Standard"


# Fix classes
aru.data.1$Latitude <- as.numeric(aru.data.1$Latitude)
aru.data.1$Longitude <- as.numeric(aru.data.1$Longitude)
aru.data.1$ARU.ID <- as.factor(aru.data.1$ARU.ID)
aru.data.1$Planting.Type <- as.factor(aru.data.1$Planting.Type)

# Filter out sites
to.remove <- c("PELI-2", "PELI-1", "HOMR-1", "HOMR-2", "STEI-1", "STEI-2")
aru.data.2 <- aru.data.1 %>% filter(!(ARU.ID %in% to.remove))

length(unique(aru.data.2$ARU.ID)) # should be 22!

# Make map, colour by treatment
aru.data.sp <- aru.data.2 %>% st_as_sf(coords=c("Longitude", "Latitude"), crs=4326)

colours <- c("#CC79A7","#0072B2")
  # Code from: https://msk678.github.io/Farbenblind.html

mapview(aru.data.sp, map.types="OpenStreetMap", col.regions=colours, zcol = "Planting.Type", legend =TRUE)
  # Code from: https://r-spatial.github.io/mapview/articles/mapview_02-advanced.html

# Save the cleaned metadata
write.csv(aru.data.2, "02_outdata/clean_metadata.csv")


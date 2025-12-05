# downloading required packages
library(pacman)
pacman::p_load(httr, jsonlite, dplyr, ggplot2, purrr)

# setup
pacman::p_load('osmdata', 'sf', 'tidyverse', 'leaflet')

# defining a bounding box (geographical area of interest)
bb <- getbb ("london uk")
london_rst <- opq(bb) %>% #gets bounding box
  add_osm_feature(key = "amenity", value = "pub") %>% #searches for charities
  osmdata_sf() #download OSM data as sf (simple features -- spatial data format in R)

head(london_rst$osm_polygons)$name

#select name and geometry for pubs
rst_osm_points <- london_rst$osm_points %>% #select point data from downloaded OSM data
  select(name, geometry) #for now just selecting the name and geometry to plot

rst_osm_polygons <- london_rst$osm_polygons %>%
  select(name, geometry)

london_charities <- rbind(rst_osm_points, rst_osm_polygons)

# visualising locations of pubs
leaflet() %>%
  addPolygons(
    data = london_rst$osm_polygons,
    label = london_rst$osm_polygons$name
  ) %>% 
  addCircles(
    data = london_rst$osm_points,
    label = london_rst$osm_points$name
  ) %>% 
  addProviderTiles("CartoDB.Positron")



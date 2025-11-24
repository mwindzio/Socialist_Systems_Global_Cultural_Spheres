#-----------------------------
#-----------------------------
#------- MAP Cultures --------
#-----------------------------
#-----------------------------
#--- fragile_states2019_12_12.do => imputation, migration wall paper work_conflicts
install.packages('pacman')
library('pacman')


# p_unload
#p_load(tmap, terra, Hmisc, foreign,  ggplot2, maps, ggthemes,  update = getOption("pac_update"))  

install.packages('tmap', dependencies = T)
install.packages('terra')
install.packages('Hmisc')
install.packages('foreign', dependencies = T)

install.packages('ggplot2')
install.packages('maps')
install.packages('ggthemes')
install.packages('dplyr')

library(ggplot2)
library(maps)
library(ggthemes)


#remove.packages("tmap")

library(tmap)
library(Hmisc)
library(foreign)
library(dplyr)
rm(list=ls())

setwd("E:/projekte/a5/WVS/data/") # mind the "/"
path1 <- "E:/projekte/a5/WVS/data/"



map_data <- read.dta("macro_data_plot09_2025.dta")
head(map_data)

names(map_data)[1]<-paste("iso3")
head(map_data)
unique(map_data$iso3)
map_data[, 1]

data("World")
head(World)

dim(World)
dim(map_data)
World$iso_link <- World$iso_a3

map_data$iso_link <- map_data$iso3
map_data$class <- map_data$predclassmacro
head(map_data)

blick <- subset(map_data, select = c(iso3, iso_link))
blick
# --- take care with merge => just keep "all.x"
World1 <- merge(World, map_data, by.x="iso_link", by.y="iso_link", all.x=T)
World1$CLASS <- as.factor(World1$predclassmacro)
# --- go ahead: define latent classes in Stata, label them and plug in labels below
dim(World1)
head(World1)
tail(World1)

summary(World1$CLASS)
#World1$culture <- NA
#World1$culture[World1$CLASS == 1] <- "1. secular, not equal, - legitimacy" 
#World1$culture[World1$CLASS == 2] <- "2. highly religious, unequal, - state legitimacy" 
#World1$culture[World1$CLASS == 3] <- "3. secular, + autonomy, some emancipation: East Asian" 
#World1$culture[World1$CLASS == 4] <- "4. still Christian (catholic + USA), legitimate state, rather equal" 
#World1$culture[World1$CLASS == 5] <- "5. secular, legitimate state, unequal, - emancipation" 
#World1$culture[World1$CLASS == 6] <- "6. mostly Muslim, -- secular, ++ unequal"
#World1$culture[World1$CLASS == 7] <- "7. WEIRD I: some secularization, ++ emancipation and equality"
#World1$culture[World1$CLASS == 8] <- "8. WEIRD II: ++ disbelief, emancipation, autonomy, equality, + secularisation"
#World1$culture[World1$CLASS == 9] <- "9. catholic, - state legitimacy and autonomy, Latin America"
#World1$culture <- as.factor(World1$culture)
#head(World1$culture)

World1$culture <- NA
World1$culture[World1$CLASS == 1] <- "1. +religious, -emancipat., +Muslim" 
World1$culture[World1$CLASS == 2] <- "2. +secular, -emancipat, +Asian former socialist" 
World1$culture[World1$CLASS == 3] <- "3. +religious, +collectivist, +illegit. State" 
World1$culture[World1$CLASS == 4] <- "4. slightly WEIRD (East Asian/Baltic)" 
World1$culture[World1$CLASS == 5] <- "5. WEIRD European, mostly protest." 
World1$culture[World1$CLASS == 6] <- "6. +secular, -liberal, +Anglo-Saxon/Catholic Voice"
World1$culture[World1$CLASS == 7] <- "7. +religious, +collectivist. +America, Catholic, African"
World1$culture[World1$CLASS == 8] <- "8. +secular, -emancipat., +former socialist, illegit. State"
World1$culture <- as.factor(World1$culture)
head(World1$culture)




# --- check the US
tm_shape(World1) + tm_layout(outer.margins=c(0.0, 0, 0.0, 0)) + tm_polygons(c("culture"))

tm_shape(World1) + tm_polygons(c("culture"))

# ----- drop Antarctica ------------
World2 <- subset(World1, continent != "Antarctica")

World1$continent
World2$continent

World2 <- World2 %>% mutate(continent=droplevels(continent))
tm_shape(World2) + tm_polygons(c("culture"), colorNA = "white")


win.metafile("world_plot2025_09_12.wmf",  res=1200)
par(mar=c(0,0,0,0)+.1)
tm_shape(World2) + tm_polygons(c("culture"), colorNA = "white")
#  + tm_add_legend(border.col = "grey40")
#  + tm_add_legend('symbol',, title="" )
#qtm(World1, fill= "culture", fill.title= "culture")
dev.off()

png("world_plot2025_09_12.png",  res=1200)
par(mar=c(0,0,0,0)+.1)
tm_shape(World2) + tm_polygons(c("culture"), colorNA = "white")
#  + tm_add_legend(border.col = "grey40")
#  + tm_add_legend('symbol',, title="" )
#qtm(World1, fill= "culture", fill.title= "culture")
dev.off()

pdf("world_plot2025_09_12.pdf")
par(mar=c(0,0,0,0)+.1)
tm_shape(World2) + tm_polygons(c("culture"), colorNA = "white")
#qtm(World1, fill= "culture", fill.title= "culture")
dev.off()


win.metafile("world_plot2025_09_12.wmf",  res=1200)
par(mar=c(0,0,0,0)+.1)
tm_shape(World2) + tm_polygons(c("culture"), colorNA = "white")
#qtm(World1, fill= "culture", fill.title= "culture")
dev.off()

#, width = 480, height = 480, units = "px", pointsize = 12, res=1200)

jpeg("world_plot2025_09_12.jpg", 
     width = 8, height = 6, units = "in", res = 1200)
par(mar=c(0,0,0,0)+.1)
tm_shape(World2) + tm_polygons(c("culture"), colorNA = "white")
#qtm(World1, fill= "culture", fill.title= "culture")
dev.off()

tiff("world_plot2025_09_12",  res=600)
tm_shape(World2) + tm_polygons(c("culture"))
dev.off()
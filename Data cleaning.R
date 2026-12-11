library("openxlsx")
library("here")
TEAM <- read.xlsx(xlsxFile = here(".","TEAM_DATA.xlsx")) 
A <- read.xlsx(xlsxFile = here(".","A.xlsx"))  
B <- read.xlsx(xlsxFile = here(".","B.xlsx")) 
P <- read.xlsx(xlsxFile = here(".","P.xlsx")) 
SE <- read.xlsx(xlsxFile = here(".","SouthEast.xlsx")) 


names(A)
unique(A$Smoker) ## find all unique values in a column
dput(unique(A$Smoker))
MAP <- c("Current"="Y") ## how values map 
A$Smoker <- MAP[A$Smoker]
A$MH.C<- factor(A$MH,levels = c("N","Y"))
A$PH.C<- factor(A$PH,levels = c("N","Y"))
A$Age<-as.numeric(A$Age)

names(TEAM)
names(TEAM) <- c("WORSE","MENTAL","ID","Age","Gender","PHYSICAL")
TEAM$Region <-"Z"
dim(TEAM)
unique(TEAM$PHYSICAL) ## find all unique values in a column
dput(unique(TEAM$PHYSICAL))
MAP.P <- c ("no"="No", "yes - often" = "Yes", "yes - sometimes" = "Yes")
TEAM$PHYSICAL <- MAP.P[TEAM$PHYSICAL]
TEAM$WORSE.C <- factor(TEAM$WORSE,levels = c("No","Yes"))
TEAM$MENTAL.C <- factor(TEAM$MENTAL,levels = c("No","Yes"))
TEAM$PHYSICAL.C <- factor(TEAM$PHYSICAL,levels = c("No","Yes"))
TEAM$Age<-as.numeric(TEAM$Age)

write.xlsx(TEAM, "TEAM_CLean.xlsx")
write.xlsx(A, "A_CLean.xlsx")

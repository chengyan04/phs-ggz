library("openxlsx")
library("here")
TEAM <- read.xlsx(xlsxFile = here(".","TEAM_DATA.xlsx")) 
A <- read.xlsx(xlsxFile = here(".","A.xlsx")) 
B <- read.xlsx(xlsxFile = here(".","B.xlsx")) 
P <- read.xlsx(xlsxFile = here(".","P.xlsx")) 
SE <- read.xlsx(xlsxFile = here(".","SouthEast.xlsx"))

View(B)
unique(B$Smoker)
dput(unique(B$Smoker))
MAP <- c("Current"="Y")
B$Smoker <- MAP[B$Smoker]
B$MH.C<- factor(B$MH,levels = c("N","Y"))
B$PH.C<- factor(B$PH,levels = c("N","Y"))
B$Age<-as.numeric(B$Age)


B$SMOKER<-MAP[B$Smoker]
B$Belief<- as.factor(B$Belief)
B$PH<- as.factor(B$PH)
B$MH<- as.factor(B$MH)
B$SES5 <- as.factor(B$SES5 )
B$Gender <- as.factor(B$Gender )
B$Region <- as.factor(B$Region )
write.xlsx(B, "B_clean.xlsx")


A_clean <- read.xlsx(xlsxFile = here(".","A_Clean.xlsx")) 
View(A_clean)
model_A<-glm(Belief~PH, family = binomial,
             data = A_clean)

Team_clean <- read.xlsx(xlsxFile = here(".","TEAM_CLean.xlsx")) 
Team_clean$WORSE.C<- as.factor(Team_clean$WORSE.C)
MOD1.crude <- glm(WORSE.C ~ PHYSICAL.C, data = Team_clean,
                  family = binomial(link =
                                      "logit"))

Team_clean$WORSE.C<- as.factor(Team_clean$WORSE.C)


class(Team_clean$WORSE.C)

summary(MOD1.crude)

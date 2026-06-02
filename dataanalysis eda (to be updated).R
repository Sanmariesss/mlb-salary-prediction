setwd("/Users/sabinanurseitova/Desktop/dataanalysis")
hitters <- read.csv("Hitters.csv", stringsAsFactors = TRUE)
#Just to check, if everithing works correctly
head(hitters)
#Now, we want to look at the structure of the dataset to understand what exactly we are working on for further EDA
str(hitters)
#checking for missing values
sum(is.na(hitters)) #total amount of missing values
colSums(is.na(hitters)) #amount of missing values per column
summary(hitters) #basic statistics for eda
#filling up missing values with median, but may just remove them later just to see how data is changing
hitters$Salary[is.na(hitters$Salary)] <- median(hitters$Salary, na.rm = TRUE)
#we want to convert categorical columns to factors, so the system would recognize them as categories, not numbers (not numerical)
hitters$League <- as.factor(hitters$League)
hitters$Division <- as.factor(hitters$Division)
hitters$NewLeague <- as.factor(hitters$NewLeague)
#checking for duplicates
hitters <- hitters[!duplicated(hitters), ]
#visualization of salary distribution to see if they are normally distributed or skewed
hist(hitters$Salary, main="Histogram of Salary", col = "lightblue", breaks = 30, probability = TRUE)
lines(density(hitters$Salary, na.rm = TRUE), col="red", lwd=2)
#after visualization, we are checking normality using Q-Q plot
qqnorm(hitters$Salary, main = "Q-Q Plot of Salary")
qqline(hitters$Salary, col="red", lwd=2)
#statistical test for normality. if p<0.05 - data not notmal, otherwise normal
shapiro.test(hitters$Salary)
#if not, we need to handle the outliers. IQR method
Q1 <- quantile(hitters$Salary, 0.25, na.rm = TRUE)
Q3 <- quantile(hitters$Salary, 0.75, na.rm = TRUE)
IQR <- Q3-Q1
lower_bound <- Q1 - 1.5*IQR
upper_bound <- Q3 + 1.5*IQR
hitters <- hitters[hitters$Salary >= lower_bound & hitters$Salary <= upper_bound, ]
#Data Visualization
boxplot(hitters$Salary, main="Boxplot of Salary", col="pink", horizontal = TRUE)
#Hits vs Salary scatter plot
plot(hitters$Hits, hitters$Salary, main = "Hits vs Salary", xlab = "Hits", ylab = "Salary", col="blue", pch=16)
#boxplot of salary by league
boxplot(Salary~League, data = hitters, main="Salary by League", col=c("red", "blue"))
#correlation heatmap
install.packages("corrplot")
cor_matrix <- cor(hitters[, sapply(hitters, is.numeric)], use = "complete.obs")
corrplot(cor_matrix, method = "color", addCoef.col = "black")
str(hitters)
sum(is.na(hitters))

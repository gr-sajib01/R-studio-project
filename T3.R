data <- read.csv("D:\\own.csv")
head(data)

str(data)

summary(data)

mean(data$Total.Score)

median(data$Total.Score)

freq_table <- table(data$Total.Score)
names(freq_table)[which.max(freq_table)]

range_val <- range(data$Total.Score)
max(range_val) - min(range_val)

var(data$Total.Score)

sd(data$Total.Score)

IQR(data$Total.Score)

quantile(data$Total.Score, probs = c(0.25, 0.75))


library(dplyr)


data %>%
  group_by(Total.Score) %>%
  summarise(
    count = n(),
    mean_Total_score = mean(Total.Score),
    sd_Total_score = sd(Total.Score),
  )



pairs(data[, c("Math.score", "Reading.score", "Writing.score", "Total.Score")],
      main = "Scatterplot Matrix of Student Performance",
      col = as.factor(data$Gender))





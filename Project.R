data <- read.csv("D:\\own.csv")

head(data)

#Scatter Plot
library(ggplot2)
ggplot(data, aes(x = Writing.score, y = Reading.score)) +
  geom_point() +
  geom_smooth(method = "lm", se = FALSE, color = "red") +
  labs(title = "Writing Score vs Reading Score", x = "Writing Score", y = "Reading Score")



#BarChart
library(ggcorrplot)
numeric_data <- data[, c("Math.score", "Reading.score", "Writing.score")]
ggcorrplot(cor(numeric_data), lab = TRUE)

colSums(is.na(data))
data_clean <- na.omit(data)
cat("Total N/A values after cleaning:", sum(is.na(data_clean)), "\n")

data_clean <- data_clean[!duplicated(data_clean),]
data_filtered <- data_clean %>% filter(Math.score > 70)
data_selected <- data_filtered %>% select(Math.score, Reading.score, Writing.score, Gender)
data_mutated <- data_selected %>%
  mutate(avg_score = (Math.score + Reading.score + Writing.score) / 3)
data_scaled <- data_selected %>%
  mutate(across(c(Math.score, Reading.score, Writing.score), ~ scale(.)[,1]))
head(data_scaled)

ggplot(data, aes(x = Gender, y = Math.score, fill = Gender)) +
  geom_boxplot() +
  labs(title = "Math Scores by Gender")

ggplot(data, aes(x = Race.ethnicity, fill = Race.ethnicity)) +
  geom_bar() +
  labs(title = "Distribution of Race/Ethnicity")




#Box Plot
ggplot(data, aes(x = Parental.level.of.education, y = Math.score)) +
  geom_boxplot(fill = "orange") +
  theme(axis.text.x = element_text(angle = 45, hjust = 1)) +
  labs(title = "Math Scores by Parental Education Level")

data %>%
  group_by(Test.preparation.course) %>%
  summarise(
    avg_math = mean(Math.score),
    avg_reading = mean(Reading.score),
    avg_writing = mean(Writing.score)
  )



#Piechart
library(dplyr)
library(ggplot2)


plot_data <- data %>%
  count(Parental.level.of.education) %>%
  mutate(percentage = n / sum(n) * 100) %>%
  mutate(label = paste0(round(percentage, 1), "%")) 

ggplot(plot_data, aes(x = "", y = n, fill = Parental.level.of.education)) +
  geom_bar(stat = "identity", width = 1) +
  coord_polar("y", start = 0) +
  theme_void() +
  geom_text(aes(label = label), position = position_stack(vjust = 0.5)) +
  labs(title = "Parental Education Level Distribution")
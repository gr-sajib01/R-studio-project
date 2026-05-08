x <- 10
if (x > 5) {
  print("x is greater than 5")
}

x <- 3
if (x > 5) {
  print("x is greater than 5")
} else {
  print("x is 5 or less")
}




score <- 75
if (score >= 90) {
  print("Grade A")
} else if (score >= 80) {
  print("Grade B")
} else if (score >= 70) {
  print("Grade C")
} else {
  print("Grade F")
}


for (i in 1:5) {
  print(paste("Iteration", i))
}


i <- 1
repeat {
  print(i)
  i <- i + 1
  if (i>5)break
}



for (i in 1:5) {
  if (i == 3) next
  print(i)
}


for (i in 1:5) {
  if (i == 4) break
  print(i)
}


add_numbers <-function(a, b) {
  return(a + b)
}

add_numbers(5,3)




is_even <- function(x) {
  if (x %% 2 == 0) {
    return(TRUE)
  } else {
    return(FALSE)
  }
}
is_even(4)



greet <- function(name = "User") {
  paste("Hello", name)
}
greet()
greet("Abir")




numbers <- 1:5
squared <- sapply(numbers, function(x) x^2)
print(squared)




#Read 

data <- read.csv("C:\\iris.csv")
head(data)

data<- read.table("C:\\iris.csv",header=TRUE,sep="\t")
head(data)




url <- "https://raw.githubusercontent.com/uiuc-cse/data-fa14/gh-pages/data/iris.csv"
data<-read.csv(url)
head(data)


#Exercises
1.
score <- 82
if (score >= 90) {
  print("Excellent")
} else if (score >= 75) {
  print("Good")
} else if (score >= 50) {
  print("Pass")
} else {
  print("Fail")
}
2.
numbers<-1:10
even_numbers<-numbers[numbers %% 2 == 0]
print(even_numbers)

total_sum<-sum(numbers)
average<-mean(numbers)

cat("Sum:",total_sum, "Mean:",average)

3.
data(iris)
head(iris)
plot(iris$Sepal.Length, iris$Petal.Length,
     main = "Sepal vs Petal Length",
     xlab = "Sepal Length",
     ylab = "Petal Length",
     col = iris$Species,
     pch = 19)

4.
multiply <- function(a, b) {
  return(a * b)
}

result <- multiply(5, 7)
cat("Product:", result)

5.
calculate_stats<-function(x){
  stats<-list(
    mean=mean(x),
    median=median(x),
    sd=sd(x)
  )
return(stats)
}
numbers <- c(10, 20, 30, 40, 50)
calculate_stats(numbers)

6.
grade_result <- function(score) {
  if (score >= 90) {
    print("A")
  } else if (score >= 75) {
    print("B")
  } else if (score >= 50) {
    print("C")
  } else {
    print("F")
  }
}

grade_result(92)
grade_result(78)
grade_result(60)
grade_result(45)

7.
students<-data.frame(
  Name=c("Rafi", "Sami", "Mita", "Nayeem", "Tisha"),
  Math=c(85, 90, 70, 60, 95),
  English=c(80, 75, 85, 70, 88),
  Science=c(78, 92, 68, 73, 90)
)
write.csv(students,"students.csv",row.names=FALSE)

data <-read.csv("students.csv")
head(data,5)
str(data)
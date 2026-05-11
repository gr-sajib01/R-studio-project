#If statement
x <- 10
if (x > 5) {
  print("x is greater than 5")
}

#If else statement
x <- 3
if (x > 5) {
  print("x is greater than 5")
} else {
  print("x is 5 or less")
}

#If..else if..else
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

#For loop
for (i in 1:5) {
  print(paste("Iteration", i))
}

i <- 1
repeat {
  print(i)
  i <- i + 1
  if (i > 5) break
}

for (i in 1:5) {
  if (i == 3) next
  print(i)
}

for (i in 1:5) {
  if (i == 4) break
  print(i)
}

numbers <- c(10, 20, 30, 40, 50)
mean(numbers) 
sum(numbers)
length(numbers)

pi_val <- 3.14159
round(pi_val, 2)

#User Defined Functions
add_numbers <- function(a, b) {
  return(a + b)
}

add_numbers(5, 3)

is_even <-function(x){
  if(x%%2==0){
    return(TRUE)
  }else{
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

#Data Read


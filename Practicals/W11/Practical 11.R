#create barplot
barplot(Measles$Cases, 
        xlab = "Year (2026 to 2000)",
        ylab = "Number of Cases", 
        main = "Yearly Measles Cases (as of November 5th, 2026)",
        col = "purple", border = NA)

#data frame idea 
df <- data.frame(
  +   symbols = c(0, 5, 10, 15, 20, 25)
  + )

#matrix idea 
mat_pch <- matrix(0:24, nrow = 5, ncol= 5, byrow = TRUE)



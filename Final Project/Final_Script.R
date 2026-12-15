#PART 1

#SET DIRECTORY
setwd()

#READ IN FILES LISTED IN GITHUB
measles_US <- read.csv("#FILE HERE", sep = ",")

#RUN FUNCTION TO ZOOM INTO SPECIFIC TIME FRAME
chop_pt_2 <- function(df, start_year, end_year){
  start_ <- which(df == as.numeric(start_year))
  end_ <- which(df == as.numeric(end_year))
  result_ <- df[start_:end_,]
  return(result_)
}

#RUN FUNCTION THAT GIVES DATA INFO
data_info <- function(df){
  plot(df[,1],df[,2],
       xlab = "Year",
       ylab = "Cases",
       main = "Cases by Year")
  abline(lm(df[,2] ~ df[,1]))
  line_ <- lm(df[,2] ~ df[,1])
  min <- min(df[,2])
  max <- max(df[,2])
  cat("Min Cases In a Year:", min, "\n")
  cat("Max Cases In a Year:", max, "\n")
  print(line_)
}

#RUN FUNCTION THAT CALCULATES PERCENT DIFFERENCES
difference <- function(df){
  difference_df <- data.frame(
    case_diff = diff(df[["Cases"]]),
    year_before = head(df[["Year"]],-1),
    year_after = tail(df[["Year"]],-1)
  )
  cases_diff_abs <- abs((diff(df[["Cases"]])) / (head(df[["Cases"]],-1)) * 100)
  difference_df_percent <- cbind(difference_df, cases_diff_abs)
  return(difference_df_percent)
}

#RUN FUNCTION THAT ISOLATES LARGE DIFFERENCES 
large_diff <- function(df){
  third_qaurt <- summary(df$cases_diff_abs)["3rd Qu."]
  df[df$cases_diff_abs > third_qaurt, ]
}

#RUN FUNCTION THAT DOES ULTIMATE ANALYSIS
ultimate_analysis <- function(data_set, start_year, end_year){ 
  chop_pt_2(data_set, start_year, end_year) |> 
    difference() |>
    large_diff()
}

#RUN FUNCTION THAT DISPLAYS ULTIMATE DATA INFO
ultimate_data_info <- function (data_set, start_year, end_year){
  chop_pt_2(data_set, start_year, end_year) |>
    data_info()
}

#FROM HERE NOW THAT YOUR FUNCTIONS ARE SET YOU CAN RUN AN ULTIMATE ANALYSIS 
#OR GET ULTIMATE DATA INFO FOR WHATEVER GROUPING OF DATA YOU WANT

#THESE FUNCTIONS WORK FOR ANY DATA SET OR ANY DISEASE 
#AS LONG AS YOU HAVE YOUR FIRST COLUMN AS YEARS AND YOUR SECOND COLUMN AS THE CASES NUMBER

#PART 2

#USING MY OWN TOOLS FROM PART 1, I DECIDED TO CREATE MORE FUNCTIONS FOR ANALYIS WHICH ARE BELOW
#THEY ARE LISTED WITH THEIR USES 

#THIS FUNCTION CHECKS FOR A CORRELATION BETWEEN THE DIFFERENCE IN A STATES 
#ACTUAL VS ACHIEVEABLE VACCINE COVERAGE AND THEIR CASES
correlation_actaul_vs_achieveable <- function(df, actual, achieveable, cases){
  diff_ <- (df[[achieveable]]-df[[actual]])
  plot(diff_, df[[cases]],
       xlab = "Difference between Actual and Achievable Mealses Coverage", 
       ylab = "Measles Cases",
       main = "Difference in Actual and Achievable Mealses Coverage vs. Measles Cases",
       col = "blue",
       pch = 4)
  print(cor(diff_, df[[cases]]))
}


#THIS FUNCTION CHECKS FOR CORRELATION BETWEEN DIFFERENCE IN 
#EXEMPTIONS IN 2011 TO 2026 AND MEASLES CASES
exemption_differences <- function(df, past, present, cases){
  diff_ <- (df[[present]]-df[[past]])
  plot(diff_, df[[cases]],
       xlab = "Difference in Exemptions from 2011 to 2026", 
       ylab = "Measles Cases",
       main = "Difference in Exemptions vs Measles Cases",
       col = "blue",
       pch = 4)
  print(cor(diff_, df[[cases]]))
}



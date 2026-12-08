#Question 1

nExp <- 1000

for (i in 1:1000){
  experiment_1 <- sample((1:6), size=2, replace=T)
  
  sums <- experiment_1[1] + experiment_1[2]
  
  exactly[i] <- (sums == 7)
  
  less[i] <- (sums < 7)
  
  more[i] <- (sums > 7)
  
}

#calculating the percents for each 

sum(less == TRUE)
#equals 441/1000 = 0.441

sum(exactly == TRUE)
#equals 156/1000 = 0.156

sum (more == TRUE)
#equals 403/1000 = 0.403

#then I calculated the probabilities 

# 0.441 x 0.0441 x 0.441 x 0.156 x 0.156 

# Question 2

setwd("C:/Users/shieb/OneDrive - Virginia Tech/Fall 2026/CompBio/IntroBiolComp-2026/Assignment2")

grades <- read.csv("2214_Grades_sim.csv", sep = ",")

#setup for student 1 
stud_1_prac <- as.numeric(grades[1,2:12]) 
#to make it a function 
prac_grade_1 <- mean(stud_1_prac)

stud_1_assignment <- as.numeric(grades[1,13:14])
assignment_grade_1 <- mean(stud_1_assignment)

stud_1_peer <- as.numeric(grades[1,15:16])
peer_grade_1 <- mean(stud_1_peer)

stud_1_topic <- as.numeric(grades[1,17])

stud_1_proposal <- as.numeric(grades[1,18])

stud_1_report <- as.numeric(grades[1,19])

stud_1_pres <- as.numeric(grades[1,20])

project_grade <- (0.05*stud_1_topic)+(0.10*stud_1_proposal)+(0.425*stud_1_report)+(0.425*stud_1_pres)

final_grade <- (0.4*prac_grade_1)+(0.15*assignment_grade_1)+(0.15*peer_grade_1)+(0.3*project_grade)

print(final_grade)


#the first students final grade was a 

#n row just means 16 for the 16 students
all_grades <- c()

system.time(for (i in 1:nrow(grades)){
stud_1_prac <- as.numeric(grades[i,2:12]) 
 
prac_grade_1 <- mean(stud_1_prac)

stud_1_assignment <- as.numeric(grades[i,13:14])

assignment_grade_1 <- mean(stud_1_assignment)

stud_1_peer <- as.numeric(grades[i,15:16])

peer_grade_1 <- mean(stud_1_peer)

stud_1_topic <- as.numeric(grades[i,17])

stud_1_proposal <- as.numeric(grades[i,18])

stud_1_report <- as.numeric(grades[i,19])

stud_1_pres <- as.numeric(grades[i,20])

project_grade <- (0.05*stud_1_topic)+(0.10*stud_1_proposal)+(0.425*stud_1_report)+(0.425*stud_1_pres)

final_grade <- (0.4*prac_grade_1)+(0.15*assignment_grade_1)+(0.15*peer_grade_1)+(0.3*project_grade)

all_grades[i] <- print(final_grade)
})

#when running system.time I got my result for time elapsed as 0.03 seconds 

#test function for calculating grade, add all the grade options 

for (x in c(91.5,91,98)){
  if (x > 80 & x < 83){
    print("B-")
    } else if (x > 83 & x < 87){
      print("B")
      } else if (x > 87 & x < 90){
        print("B+")
        } else if (x > 90 & x < 93){
          print("A-")
          } else if (x > 92 & x < 101){
            print("A")
            }
}

#function for calculating all the grades 

for (x in c(all_grades)){
  if (x > 0 & x < 60){
    print("F")
  } else if (x > 60 & x < 63){
    print ("D-")
  } else if (x > 63 & x < 67){
    prin("D")
  } else if (x > 67 & x < 70){
    print("D+")
  } else if (x > 70 & x < 73){
    print("C-")
  } else if (x > 73 & x < 77){
    print("C")
  } else if (x > 77 & x < 80){
    print("C+")
  } else if (x > 80 & x < 83){
    print("B-")
  } else if (x > 83 & x < 87){
    print("B")
  } else if (x > 87 & x < 90){
    print("B+")
  } else if (x > 90 & x < 93){
    print("A-")
  } else if (x > 93 & x < 100){
    print("A")
  }
}

df_all_grades <- cbind(grades, all_grades)

is.data.frame(df_all_grades)

#for part c with vectorization do same thing but now do rowSums()
vectorization_stud <- grades$Student

system.time({(vectorization_stud) 

vec_prac_grade_1 <- rowSums(grades[vectorization_stud,2:12])/11 

vec_stud_1_assignment <- rowSums(grades[vectorization_stud,13:14])/2 

vec_stud_1_peer <- rowSums(grades[vectorization_stud,15:16])/2 

vec_stud_1_topic <- grades$Project_Topic 

vec_stud_1_proposal <- grades$Project_Proposal_Pres 

vec_stud_1_report <- grades$Project_Final_Report 

vec_stud_1_pres <- grades$Project_Final_Pres 

vec_stud_1_topic + vec_stud_1_proposal 

vec_grades <- (vec_prac_grade_1 * 0.4) + (vec_stud_1_assignment * 0.15) +(vec_stud_1_peer * 0.15) + 
  (vec_stud_1_topic * 0.015) + (vec_stud_1_proposal * 0.03) + (vec_stud_1_report * 0.1275) + (vec_stud_1_pres * 0.1275)})

#when checking the time it says 0.01 seconds, making vectorization faster 


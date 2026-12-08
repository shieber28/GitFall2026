# Assignment 2: R and HPC 
## 1. Loaded Dice?
* A. For my R function that uses simulation to generate the expected distribution I wrote the follwoing code...
````
nExp <- 1000

for (i in 1:1000){
  experiment_1 <- sample((1:6), size=2, replace=T)
  
  sums <- experiment_1[1] + experiment_1[2]
  
  exactly[i] <- (sums == 7)
  
  less[i] <- (sums < 7)
  
  more[i] <- (sums > 7)
  
}
````
I added in the ````exactly[i] <- (sums == 7)````, ````less[i] <- (sums < 7)````, and ````more[i] <- (sums > 7)```` to save when the dice landed to exactly 7, less than 7, and more than 7, which I will use for the next part. 

* B. Using what I got above, to calculate the probability of the dice adding to exactly 7, less than 7, and more than 7, I used the following code and then handheld calculations...
````
sum(less == TRUE)
# equals 441/1000 = 0.441

sum(exactly == TRUE)
#equals 156/1000 = 0.156

sum (more == TRUE)
#equals 403/1000 = 0.403
````
I used the function ````sum(_____ = TRUE)```` to see how many times each value type was true, aka how many times that was the result. From there I simply divided the number by 1000, to get a decimal percent point. 

* C. To check the probability that my friend's winning streak was due to chance if they were using a fair die, I used the simple calculations below...
````
# 0.441 x 0.0441 x 0.441 x 0.156 x 0.156
````
I multiplied 0.441 three times since the friend had bet for less than 7 three times, and then multiplied that by 0.156 twice since the friend had bet on exactly 7 twice. 

My answer ended up being ~ 0.0021, which is super small, indicating that there was a very very small chance that this happened with fair die. 

## 2. Calculating final grades
Before beginning I made sure I was in the correct directory using ````cd```` and then I set up grades, ````grades <- read.csv("2214_Grades_sim.csv", sep = ",")````
* A. For the first section I tested out how I was going to write my function using student one as a test. I created the following code...
````
#student 1's total practical scores added up and then the mean
stud_1_prac <- as.numeric(grades[1,2:12])
prac_grade_1 <- mean(stud_1_prac)

#student 1's total assignment scores added up and then the mean
stud_1_assignment <- as.numeric(grades[1,13:14])
assignment_grade_1 <- mean(stud_1_assignment)

#student 1's total peer grading scores added up and then the mean
stud_1_peer <- as.numeric(grades[1,15:16])
peer_grade_1 <- mean(stud_1_peer)

#for the final project scores, I just took each column individually, so there was no need to find the means

#student 1's topic grade 
stud_1_topic <- as.numeric(grades[1,17])

#student 1's proposal grade
stud_1_proposal <- as.numeric(grades[1,18])

#student 1's report grade 
stud_1_report <- as.numeric(grades[1,19])

#student 1's presentation grade
stud_1_pres <- as.numeric(grades[1,20])

#equation to calculate the total project grade 
project_grade <- (0.05*stud_1_topic)+(0.10*stud_1_proposal)+(0.425*stud_1_report)+(0.425*stud_1_pres)

#equation to calculate the final grade for the student  
final_grade <- (0.4*prac_grade_1)+(0.15*assignment_grade_1)+(0.15*peer_grade_1)+(0.3*project_grade)

#this prints out the final grade as it's number value with decimals 
print(final_grade)
````
From here I worked on turning this into a function, which you can see I applied to the loop below...

* B. To create a function and loop that could apply to the whole table I used the following code...
````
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
````
This is basically the same setup as what I did with student 1, except now the 1 from student 1 is replaced by i so it can act as any of the students 1 through 16. Additionally, at the beginning I set up an empty vector so that all results could be saved at the end. This function ends up printing out all the grades in their number form. ````system.time```` is included in this function, but that's for later questions. 
* C. For this part I took the ideas from above, but used vectorization instead....
````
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
````
For this section I calculated the final grade a little bit differently. Rather than calculating the project total grade, and then final grade, I just took the actual percents each part of the project was and put that into a full equation for the final grade. I still got all the same grades! Here I didn't need a for loop, since I had created vectors and the vectorization_stud which had the Student numbers in it. 

I checked the time it took for both my for loop and vectorization methods and found that it took 0.03 seconds with the for loop and 0.01 seconds with vectorization, making it slightly faster. In this case it's not a large difference, but I could imagine when running a lot of code or dealing with a lot of data, it could make a noticeable difference. 

*D. To turn all these number grades into actual letter grades I created the following loop, which just loops through each number grade, and checks which letter grade it matches up with using if and else if...
````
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
````
The grades are given by what their number grade is greater than and less than, and then their letter grade is printed out. 

## 3. Parallelize that!
* A. To begin logging into the ````Tinkercliffs```` cluster, I first opened up a Windows PowerShell terminal. On the terminal I typed in the ssh and tinkercliffs sign in. I used duo mobile to authenticate my login.

  Then from there I used ````cd /scratch/marquezlab/BIOL2214/```` to get into the proper directory.

  I used ````ls```` to see all the files in the folder. And also used ```` less SampleList.txt````     and ````less download_clean_qc.sh```` to take a look at the files in the folder.

* B. I used ````mkdir```` while in the same folder to create a folder within that folder with my name on it, where I could do my work. Then I used ````cd```` to get into this folder.

* C. To start I copied over the files that were in the BIOL2214 folder into my folder using ````cp````, where I gave the path to the file I wanted to copy, and then the path to my folder where I wanted it copied to.

From here I continued to try lot's of different code types and got the closest with the following code...
````
for i var in `head -n 10 SampleList.txt`;
  do
  sbatch --account=biol2214--time=0:5:00--cpus-per-task=2--mem=8GB
  --export="$var=value"
  download_clean_qc.sh
done
````
Then once discussing, we noticed that my variables were wrong, I should have been using i in .... and sample=$i. The for i saves each of the samples in the long list as i, and then when we put sample=$i, we're telling our script that each i is the sample, which the script needs. This code looks like this...
````
for i in `cat SampleList.txt`;
  do
  sbatch --account=biol2214 --time=0:5:00 --cpus-per-task=2 --mem=8GB --export sample=$i
  download_clean_qc.sh
done
````
Previously, even earlier I had actually been trying...
````
--export sample=$i
````
but I was still getting error messages but it was likely for other reasons, since that was the correct assignment. 

All my files are now found in my folder within the BIOL2214 folder. 

#SET WORKING DIRECTORY TO WHEREVER YOU SAVED FILES, THIS IS DIFFERENT FOR EVERYONE 
setwd()

#READ IN DATA SETS
measles_US <- read.csv("US_Measles_Cases_final_project.csv", sep = ",")

exemption <- read.csv("Exemptions_Data_csv_final_project.csv", sep = ",")

achieveable_ <- read.csv("Acheiveable_MMR_Coverage_By_State_final_project.csv", sep = ",")

#RUN ULTIMATE DATA INFO FUNCTION FOR THE YEARS 1962 TO 2000, WILL RESULT IN A GRAPH 
#ALONG WITH SOME ADDITIONAL STATS ON THE DATASET 
ultimate_data_info(measles_US, 1962, 2000)

#RUN ULTIMATE ANALYSIS FUNCTION FOR THE YEARS 1962 TO 2000, WILL RESULT IN A TABLE WITH THE MOST 
#SUBSTANTIAL PERCENT DIFFERENCES IN CASES, ALONG WITH THEIR CORRESPONDING YEARS, AND ACTUAL DIFFERENCES
ultimate_analysis(measles_US, 1962, 2000)

#RUNS A TEST FOR CORRELATION BETWEEN THE DIFFERENCE IN ACTUAL VS ACHIEVEABLE MMR COVERAGE IN SCHOOL
#CHILDREN AND MEASLES CASES BY STATE
correlation_actaul_vs_achieveable(achieveable_, "MMR_Coverage", "Potential_Coverage", "Measles_Cases")

#RUNS A TEST FOR CORRELATION BETWEEN THE DIFFERENCE IN EXEMPTIONS NOW IN 2026 AND EXEMPTIONS IN 2011 
#FOR SCHOOL AGED CHILDREN, AND MEASLES CASES BY STATE
exemption_differences(exemption, "Exemption_2011", "Exemption_2026", "Measles_Cases")



 


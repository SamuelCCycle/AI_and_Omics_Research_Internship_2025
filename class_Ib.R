###TASK1####

# First, create a main project folder:
# Go to the File menu > select 'New Project' > choose 'New Directory' > then 'New Project'
# Name your project and choose the location (your main folder)
# R will create a .Rproj file and set it as your working environment
# check the name of project on top right corner of RStudio

# 1. Set Working Directory
# Create a new folder on your computer "AI_Omics_Internship_2025".

# 2. Create Project Folder

# In RStudio, create a new project named "Module_I" in your "AI_Omics_Internship_2025" folder.
# Inside the project directory, create the following subfolders using R code:

dir.create("clean_data")
dir.create("scripts")
dir.create("results") 
dir.create("plots")


#3. import data from csv

data <- read.csv(file.choose())
View(data)
str(data)

# convert character into a numeric factor
data$smoker_fac <- as.factor(data$smoker)
data$smoker_num <- ifelse(data$smoker_fac == "Yes", 1, 0)

write.csv(data, file =  "clean_data/patient_info_clean.csv") #save in clean_data


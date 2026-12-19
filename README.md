# Getting and Cleaning Data Course Project

This project cleans the UCI HAR Dataset (Samsung Galaxy S smartphone accelerometer data) and creates a tidy data set.

## Files

- `run_analysis.R`: script that does all the cleaning
- `CodeBook.md`: describes the variables, data and transformations
- `tidy_data.txt`: final tidy data set (output)

## How to run

1. Download and unzip the data from the course link.
2. Keep the `UCI HAR Dataset` folder in the same folder as `run_analysis.R`.
3. Install dplyr: `install.packages("dplyr")`
4. Run: `source("run_analysis.R")`
5. `tidy_data.txt` is created in the working directory.

## What the script does

1. Merges the training and test sets into one data set.
2. Extracts only the measurements on the mean and standard deviation.
3. Uses descriptive activity names (WALKING, SITTING, etc.).
4. Labels the data set with descriptive variable names.
5. Creates a second tidy data set with the average of each variable for each activity and each subject.
library(dplyr)

# Working directory = "UCI HAR Dataset" folder irukkura idam
path <- "UCI HAR Dataset"

# Common files
features <- read.table(file.path(path, "features.txt"),
                       col.names = c("n", "feature"))
activities <- read.table(file.path(path, "activity_labels.txt"),
                         col.names = c("code", "activity"))

# Train
x_train <- read.table(file.path(path, "train/X_train.txt"), col.names = features$feature)
y_train <- read.table(file.path(path, "train/y_train.txt"), col.names = "code")
s_train <- read.table(file.path(path, "train/subject_train.txt"), col.names = "subject")

# Test
x_test <- read.table(file.path(path, "test/X_test.txt"), col.names = features$feature)
y_test <- read.table(file.path(path, "test/y_test.txt"), col.names = "code")
s_test <- read.table(file.path(path, "test/subject_test.txt"), col.names = "subject")

# Step 1: Merge train + test
merged <- cbind(
  rbind(s_train, s_test),
  rbind(y_train, y_test),
  rbind(x_train, x_test)
)

# Step 2: Mean & std columns only
tidy <- merged %>%
  select(subject, code, contains("mean"), contains("std"))

# Step 3: Descriptive activity names
tidy$code <- activities[tidy$code, "activity"]
names(tidy)[2] <- "activity"

# Step 4: Descriptive variable names
names(tidy) <- gsub("^t", "Time", names(tidy))
names(tidy) <- gsub("^f", "Frequency", names(tidy))
names(tidy) <- gsub("Acc", "Accelerometer", names(tidy))
names(tidy) <- gsub("Gyro", "Gyroscope", names(tidy))
names(tidy) <- gsub("Mag", "Magnitude", names(tidy))
names(tidy) <- gsub("BodyBody", "Body", names(tidy))
names(tidy) <- gsub("\\.mean", "Mean", names(tidy), ignore.case = TRUE)
names(tidy) <- gsub("\\.std", "STD", names(tidy), ignore.case = TRUE)
names(tidy) <- gsub("\\.+", "", names(tidy))

# Step 5: Average for each subject and activity
final <- tidy %>%
  group_by(subject, activity) %>%
  summarise(across(everything(), mean), .groups = "drop")

write.table(final, "tidy_data.txt", row.names = FALSE)
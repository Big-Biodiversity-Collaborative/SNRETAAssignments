### Ranking for allocating grad teaching assistants and graders in courses
### last modified: 28 Apr 2025

# Location of file (if a local copy exists); change as necessary
infile <- "~/Desktop/data-forecast.csv"

# Destination file for output (local); change as necessary
outfile <- "~/Desktop/TARanks-Forecast-A.csv"

# Pick weighting scheme ("A" or "W"); change as necessary per SPC advisement
# "A" weights contact hours and grading effort equivalently (default)
# "W" gives greater weight to contact hours over grading effort
scheme <- "A"

# Set weights
w.enroll   <- 0.30
w.contact  <- 0.30
w.g_effort <- 0.30
w.core     <- 0.05
w.TA       <- 0.05

# If scheme is set to "W", need to update contact & grading effort weights
if (scheme == "W") {
  w.contact  <- 0.45
  w.g_effort <- 0.15
}

# Read in file (assumes a local copy, see prior version of code at the end of 
# the script for a way of reading from a file on Google Drive)
course_data <- read.csv(file = infile)

# Replace missing values with zeroes
course_data[is.na(course_data)] <- 0

# Sum TA involvement and add to dataframe
course_data$TATotal <- course_data$TAGrade + course_data$TACommunicate + 
  course_data$TATutor + course_data$TALecture

# Standardize input data (i.e., transform to a Z-score)
course_data$z.enroll   <- scale(course_data$PastEnrollment)
course_data$z.contact  <- scale(course_data$TermContactHour)
course_data$z.g_effort <- scale(course_data$TermGradingHour)
course_data$z.core     <- scale(course_data$CoreCourse)
course_data$z.TA       <- scale(course_data$TATotal)

# Compute score for each course: multiply weights by input data
course_data$Score <- (course_data$z.enroll * w.enroll) + 
  (course_data$z.contact * w.contact ) + 
  (course_data$z.g_effort * w.g_effort) + 
  (course_data$z.core * w.core) + 
  (course_data$z.TA * w.TA)

# Re-order data frame by scores, from high to low
course_data <- course_data[order(course_data$Score, decreasing = TRUE), ]

# Add rank column (highest score = rank 1)
course_data$Rank <- 1:nrow(course_data)

# Select only desired columns for output: Course, Term, Modality, Score, Rank
output <- course_data[, c("Course", "CourseTitle", "Term", "Instructor", "Modality", "Rank", "Score")]

# Print to screen as reality check
print(output)

                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     # Save output to file (filename set at start of script)
write.csv(x = output, 
          file = outfile,
          row.names = FALSE)



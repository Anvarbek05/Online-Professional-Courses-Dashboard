# Dataset Documentation

## Dataset

Online Skill Building and Professional Development Courses

## Source

Dataset source URL: [Add the verified source URL]

License: [Verify before redistribution]

## CSV Files

- students.csv
- courses.csv
- enrollments.csv
- quizzes.csv
- quiz_results.csv
- payments.csv

These are the logical dataset names. Original downloaded filenames may differ.

## Import Instructions

1. Create the PostgreSQL database.
2. Run `sql/01_schema.sql`.
3. Import the CSV files using pgAdmin Import/Export Data.
4. Enable the Header option.
5. Select CSV format and comma delimiter.
6. Import parent tables before dependent tables.

Recommended import order:

1. students
2. courses
3. enrollments
4. quizzes
5. quiz_results
6. payments

## Notes

CSV files are not included in this repository until their redistribution permissions are verified.

Local Windows paths must be adjusted for each environment.
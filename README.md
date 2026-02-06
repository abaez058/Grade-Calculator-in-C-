# Grade Management System

A C-based student grade management system that tracks student records, manages assessment grades, and calculates comprehensive statistics.

## Overview

This system allows educators to manage student grades across multiple assessment types, automatically calculate averages, convert numerical grades to letter grades, and generate class-wide statistics.

## Features

- **Student Management**: Add and track up to 100 students
- **Grade Tracking**: Record grades for 4 assessment types:
  - Quizzes
  - Assignments
  - Midterm exams
  - Final exams
- **Grade Validation**: Automatic validation of grade inputs (0-100 range)
- **Letter Grade Conversion**: Automatic conversion using standard grading scale
- **Student Search**: Efficient lookup by student ID
- **Statistics Generation**: Comprehensive class analytics including:
  - Average scores per assessment type
  - Minimum and maximum grades
  - Grade distribution (A, B, C, D, F counts)
  - Individual student averages

## Grading Scale

| Letter Grade | Numerical Range |
|--------------|----------------|
| A | 90.0 - 100.0 |
| B | 80.0 - 89.9 |
| C | 70.0 - 79.9 |
| D | 60.0 - 69.9 |
| F | Below 60.0 |
| N | No grades entered |

## File Structure

```
grade-management-system/
├── functions.c          # Main implementation file (8 core functions)
├── grade_system.h       # Header file with constants and declarations
└── README.md           # This file
```

## Core Functions

### 1. Grade Validation
```c
int isValidGrade(float grade)
```
Validates if a grade falls within acceptable range (0-100).

**Returns:**
- `OPERATION_SUCCESS (1)` if valid
- `OPERATION_INVALID_INPUT (-1)` if invalid

### 2. Letter Grade Conversion
```c
char getLetterGrade(float average)
```
Converts numerical average to letter grade.

**Returns:** Letter grade character (A, B, C, D, F, or N)

### 3. Student Search
```c
int findStudentByID(int id)
```
Searches for a student using linear search.

**Returns:** 
- Array index if found
- `OPERATION_NOT_FOUND (0)` if not found

### 4. Student Average Calculation
```c
float calculateStudentAverage(int studentIndex)
```
Calculates average grade for a specific student across all entered assessments.

**Returns:**
- Average grade (0-100)
- `-1.0` if no grades entered or invalid index

### 5. Add Student
```c
int addStudent(int studentID)
```
Adds a new student to the system with validation checks.

**Validation:**
- Checks system capacity
- Validates student ID (1 - 99999)
- Prevents duplicate IDs

**Returns:** Status code indicating success or specific error

### 6. Enter Grade
```c
int enterGrade(int studentID, int assessmentType, float grade)
```
Records a grade for a specific student and assessment type.

**Parameters:**
- `studentID`: Student's unique identifier
- `assessmentType`: 1=Quiz, 2=Assignment, 3=Midterm, 4=Final
- `grade`: Numerical grade (0-100)

**Returns:** Status code indicating success or specific error

### 7. Display Student Grades
```c
int displayStudentGrades(int studentID)
```
Retrieves student information for display purposes.

**Returns:**
- `OPERATION_SUCCESS` if student found
- `OPERATION_NOT_FOUND` if student doesn't exist

### 8. Calculate Statistics
```c
int calculateStatistics(void)
```
Generates comprehensive class statistics including assessment averages and grade distribution.

**Calculates:**
- Per-assessment statistics (average, count, min, max)
- Overall grade distribution counts

**Returns:**
- `OPERATION_SUCCESS` if calculated
- `OPERATION_NOT_FOUND` if no students in system

## System Constraints

- **Maximum Students**: 100
- **Maximum Student ID**: 99999
- **Grade Range**: 0.0 - 100.0
- **Assessment Types**: 4 (Quiz, Assignment, Midterm, Final)

## Return Codes

| Code | Constant | Meaning |
|------|----------|---------|
| 1 | OPERATION_SUCCESS | Operation completed successfully |
| 0 | OPERATION_NOT_FOUND | Student/data not found |
| -1 | OPERATION_INVALID_INPUT | Invalid input provided |
| -2 | OPERATION_DUPLICATE_ERROR | Duplicate student ID |
| -3 | OPERATION_CAPACITY_ERROR | System at maximum capacity |

## Data Storage

The system uses global arrays to store:
- `studentIDs[]`: Student identification numbers
- `quizGrades[]`: Quiz grades for each student
- `assignmentGrades[]`: Assignment grades
- `midtermGrades[]`: Midterm exam grades
- `finalGrades[]`: Final exam grades
- `assessmentStats[16]`: Statistical data for all assessments
- `gradeDistributionCounts[5]`: Count of each letter grade

## Usage Example

```c
// Add students
addStudent(12345);
addStudent(67890);

// Enter grades
enterGrade(12345, ASSESSMENT_QUIZ, 95.0);
enterGrade(12345, ASSESSMENT_MIDTERM, 88.5);
enterGrade(67890, ASSESSMENT_FINAL, 92.0);

// Calculate statistics
calculateStatistics();

// Display student information
displayStudentGrades(12345);
```

## Compilation

To compile the system (assuming you have a driver program):

```bash
gcc -o grade_system functions.c driver.c grade_system.h
./grade_system
```

## Implementation Notes

- All grades are initialized to `-1.0` (GRADE_NOT_ENTERED) when a student is added
- Student averages only include entered grades (not all 4 assessments are required)
- Linear search is used for student lookup (O(n) time complexity)
- Statistics are recalculated each time `calculateStatistics()` is called

## Error Handling

The system includes robust error handling for:
- Invalid grade values
- Non-existent students
- Duplicate student IDs
- System capacity limits
- Invalid assessment types
- Invalid array indices

## Author

Student Implementation Template

## License

Educational use only

---

**Note**: This is a student assignment implementation. The file should be renamed from the template to `functions.c` before compilation.

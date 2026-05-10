"""
data_generation.py
Populates the students and enrollments tables with 10,000 rows each.
Run AFTER creating the schema with schema.sql.
"""

import random
import psycopg2
from datetime import date, timedelta

DB_CONFIG = {
    'host':     'localhost',
    'database': 'assignment04',
    'user':     'bharathbabujagarlamudi',
    'password': 'Enter Password'
}

first_names = [
    'James', 'Mary', 'John', 'Patricia', 'Robert', 'Jennifer', 'Michael',
    'Linda', 'William', 'Barbara', 'David', 'Susan', 'Richard', 'Jessica',
    'Joseph', 'Sarah', 'Thomas', 'Karen', 'Charles', 'Lisa'
]

last_names = [
    'Smith', 'Johnson', 'Williams', 'Brown', 'Jones', 'Garcia', 'Miller',
    'Davis', 'Wilson', 'Anderson', 'Taylor', 'Thomas', 'Moore', 'Jackson',
    'Martin', 'Lee', 'Perez', 'Thompson', 'White', 'Harris'
]

majors = [
    'Computer Science', 'Mathematics', 'Physics', 'Chemistry', 'Biology',
    'Engineering', 'Business', 'Psychology', 'History', 'English'
]

year_levels = ['Freshman', 'Sophomore', 'Junior', 'Senior']

cities  = ['Phoenix', 'Tempe', 'Scottsdale', 'Mesa', 'Chandler', 'Gilbert', 'Glendale']
states  = ['AZ', 'CA', 'TX', 'NY', 'FL', 'IL', 'PA', 'OH', 'GA', 'NC']

courses = [
    'Intro to Programming', 'Data Structures', 'Algorithms', 'Database Systems',
    'Operating Systems', 'Computer Networks', 'Machine Learning', 'Web Development',
    'Software Engineering', 'Discrete Mathematics'
]

departments = [
    'Computer Science', 'Mathematics', 'Physics', 'Chemistry', 'Biology',
    'Engineering', 'Business', 'Psychology', 'History', 'English'
]

instructors = [
    'Dr. Smith', 'Dr. Johnson', 'Dr. Williams', 'Dr. Brown', 'Dr. Jones',
    'Prof. Garcia', 'Prof. Miller', 'Prof. Davis', 'Prof. Wilson', 'Prof. Anderson'
]

grades    = ['A', 'A-', 'B+', 'B', 'B-', 'C+', 'C', 'C-', 'D', 'F']
semesters = ['Spring', 'Fall', 'Summer']
statuses  = ['Enrolled', 'Completed', 'Dropped', 'Withdrawn']


def make_students(n=10000):
    rows = []
    for i in range(n):
        first  = random.choice(first_names)
        last   = random.choice(last_names)
        email  = f"{first.lower()}.{last.lower()}{i}@university.edu"
        age    = random.randint(18, 28)
        gpa    = round(random.uniform(1.5, 4.0), 2)
        major  = random.choice(majors)
        year   = random.choice(year_levels)
        phone  = f"555-{random.randint(100, 999)}-{random.randint(1000, 9999)}"
        city   = random.choice(cities)
        state  = random.choice(states)
        enroll = date.today() - timedelta(days=random.randint(0, 1500))
        rows.append((first, last, email, age, gpa, major, year, phone, city, state, enroll))
    return rows


def make_enrollments(student_ids, n=10000):
    rows = []
    for _ in range(n):
        rows.append((
            random.choice(student_ids),
            random.choice(courses),
            random.choice(departments),
            random.choice([1, 2, 3, 4]),
            random.choice(instructors),
            random.choice(grades),
            random.choice(semesters),
            random.randint(2020, 2024),
            f"Room {random.randint(100, 500)}",
            random.choice(statuses)
        ))
    return rows


conn = psycopg2.connect(**DB_CONFIG)
cur  = conn.cursor()

print("Inserting 10,000 students...")
cur.executemany("""
    INSERT INTO students
        (first_name, last_name, email, age, gpa, major, year_level,
         phone, city, state, enrollment_date)
    VALUES (%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s)
""", make_students(10000))
conn.commit()

cur.execute("SELECT student_id FROM students")
ids = [r[0] for r in cur.fetchall()]

print("Inserting 10,000 enrollments...")
cur.executemany("""
    INSERT INTO enrollments
        (student_id, course_name, department, credits, instructor,
         grade, semester, year, room_number, status)
    VALUES (%s,%s,%s,%s,%s,%s,%s,%s,%s,%s)
""", make_enrollments(ids, 10000))
conn.commit()

cur.close()
conn.close()
print("Done! Both tables populated with 10,000 rows each.")

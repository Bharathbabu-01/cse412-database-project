from flask import Flask, render_template, request, jsonify
import psycopg2
import time

app = Flask(__name__)

DB_CONFIG = {
    'host': 'localhost',
    'database': 'assignment04',
    'user': 'bharathbabujagarlamudi',
    'password': 'Enter Password'
}

def get_conn():
    return psycopg2.connect(**DB_CONFIG)

def drop_all_indexes(cur, conn):
    cur.execute("DROP INDEX IF EXISTS idx_students_major;")
    cur.execute("DROP INDEX IF EXISTS idx_enrollments_instructor;")
    conn.commit()

def create_all_indexes(cur, conn):
    cur.execute("CREATE INDEX IF NOT EXISTS idx_students_major ON students(major);")
    cur.execute("CREATE INDEX IF NOT EXISTS idx_enrollments_instructor ON enrollments(instructor);")
    conn.commit()

@app.route('/')
def index():
    return render_template('index.html')

@app.route('/search/no_index/single')
def no_index_single():
    major = request.args.get('q', 'Computer Science')
    conn = get_conn()
    cur = conn.cursor()
    drop_all_indexes(cur, conn)
    start = time.time()
    cur.execute("SELECT student_id, first_name, last_name, email, major, gpa FROM students WHERE major = %s LIMIT 5", (major,))
    rows = cur.fetchall()
    elapsed = round((time.time() - start) * 1000, 4)
    cur.close()
    conn.close()
    return jsonify({'time': elapsed, 'results': [list(r) for r in rows], 'columns': ['Student ID', 'First Name', 'Last Name', 'Email', 'Major', 'GPA']})

@app.route('/search/no_index/join')
def no_index_join():
    instructor = request.args.get('q', 'Dr. Smith')
    conn = get_conn()
    cur = conn.cursor()
    drop_all_indexes(cur, conn)
    start = time.time()
    cur.execute("""
        SELECT s.student_id, s.first_name, s.last_name, e.course_name, e.instructor, e.grade
        FROM students s
        JOIN enrollments e ON s.student_id = e.student_id
        WHERE e.instructor = %s
        LIMIT 5
    """, (instructor,))
    rows = cur.fetchall()
    elapsed = round((time.time() - start) * 1000, 4)
    cur.close()
    conn.close()
    return jsonify({'time': elapsed, 'results': [list(r) for r in rows], 'columns': ['Student ID', 'First Name', 'Last Name', 'Course', 'Instructor', 'Grade']})

@app.route('/search/with_index/single')
def with_index_single():
    major = request.args.get('q', 'Computer Science')
    conn = get_conn()
    cur = conn.cursor()
    create_all_indexes(cur, conn)
    start = time.time()
    cur.execute("SELECT student_id, first_name, last_name, email, major, gpa FROM students WHERE major = %s LIMIT 5", (major,))
    rows = cur.fetchall()
    elapsed = round((time.time() - start) * 1000, 4)
    cur.close()
    conn.close()
    return jsonify({'time': elapsed, 'results': [list(r) for r in rows], 'columns': ['Student ID', 'First Name', 'Last Name', 'Email', 'Major', 'GPA']})

@app.route('/search/with_index/join')
def with_index_join():
    instructor = request.args.get('q', 'Dr. Smith')
    conn = get_conn()
    cur = conn.cursor()
    create_all_indexes(cur, conn)
    start = time.time()
    cur.execute("""
        SELECT s.student_id, s.first_name, s.last_name, e.course_name, e.instructor, e.grade
        FROM students s
        JOIN enrollments e ON s.student_id = e.student_id
        WHERE e.instructor = %s
        LIMIT 5
    """, (instructor,))
    rows = cur.fetchall()
    elapsed = round((time.time() - start) * 1000, 4)
    cur.close()
    conn.close()
    return jsonify({'time': elapsed, 'results': [list(r) for r in rows], 'columns': ['Student ID', 'First Name', 'Last Name', 'Course', 'Instructor', 'Grade']})

if __name__ == '__main__':
    app.run(debug=True)

import mysql.connector

# Connect to MySQL
db = mysql.connector.connect(
    host="localhost",
    user="root",
    password="root",
    database="academic_insti"
)
cursor = db.cursor()

def add_course_to_teaching():
    dept_id = input("Enter department ID: ")
    course_id = input("Enter course ID: ")
    teacher_id = input("Enter teacher (empId): ")
    class_room = input("Enter classroom: ")

    cursor.execute("SELECT courseId FROM course WHERE courseId = %s", (course_id,))
    if not cursor.fetchone():
        print("Invalid course ID.")
        return

    cursor.execute("SELECT empId FROM professor WHERE empId = %s", (teacher_id,))
    if not cursor.fetchone():
        print("Invalid teacher ID.")
        return

    try:
        cursor.execute("""
            INSERT INTO teaching (empId, courseId, sem, year, classRoom)
            VALUES (%s, %s, 'even', 2006, %s)
        """, (teacher_id, course_id, class_room))
        db.commit()
        print("Course added to teaching successfully.")
    except mysql.connector.Error as err:
        print(f"Error: {err}")
        db.rollback()

def enroll_student():
    roll_no = input("Enter student roll number: ")
    course_ids = input("Enter course IDs (comma separated): ").split(',')

    cursor.execute("SELECT rollNo FROM student WHERE rollNo = %s", (roll_no,))
    if not cursor.fetchone():
        print("Student does not exist.")
        return

    for course_id in course_ids:
        course_id = course_id.strip()
        cursor.execute("""
            SELECT preReqCourse FROM prerequisite WHERE courseId = %s
        """, (course_id,))
        prereqs = cursor.fetchall()

        passed = True
        for (prereq,) in prereqs:
            cursor.execute("""
                SELECT grade FROM enrollment
                WHERE rollNo = %s AND courseId = %s AND grade NOT IN ('F', NULL)
            """, (roll_no, prereq))
            if not cursor.fetchone():
                passed = False
                print(f"Cannot enroll in {course_id}. Prerequisite {prereq} not passed.")
                break

        if passed:
            try:
                cursor.execute("""
                    INSERT INTO enrollment (rollNo, courseId, sem, year)
                    VALUES (%s, %s, 'even', 2006)
                """, (roll_no, course_id))
                db.commit()
                print(f"Enrolled in {course_id} successfully.")
            except mysql.connector.Error as err:
                print(f"Error enrolling in {course_id}: {err}")
                db.rollback()

# Main CLI
def main():
    while True:
        print("\n1. Add Course to Teaching")
        print("2. Enroll Student")
        print("3. Exit")
        choice = input("Select option: ")

        if choice == '1':
            add_course_to_teaching()
        elif choice == '2':
            enroll_student()
        elif choice == '3':
            break
        else:
            print("Invalid choice")

if __name__ == "__main__":
    main()

 /*                                                                                                with /*
Purpose:
Creates a Course table to store course information.

Constraints used:
1. PRIMARY KEY
2. AUTO_INCREMENT
3. NOT NULL
4. UNIQUE
5. DEFAULT
6.. FOREIGN KEY
*/

use college_db;

CREATE TABLE course
(
    course_id INT PRIMARY KEY AUTO_INCREMENT,

    course_name VARCHAR(100) NOT NULL UNIQUE,
    
    course_code VARCHAR(40) UNIQUE NOT NULL,
    
    course_duration INT CHECK (course_duration > 0),

    fees INT CHECK (fees > 0),
	
    department_status VARCHAR(20) DEFAULT 'Active',

    department_id INT NOT NULL,

    FOREIGN KEY (department_id)
    REFERENCES department(department_id)
);
drop table course;

-- Display the table structure
DESCRIBE course;
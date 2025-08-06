-- Sample Data Insertion

-- Insert Categories
INSERT INTO Categories (category_name) VALUES ('SQL Basics'), ('Python Programming');

-- Insert Quizzes
INSERT INTO Quizzes (category_id, quiz_title) VALUES (1, 'SQL Beginner Quiz'), (2, 'Python Basics Quiz');

-- Insert Questions for SQL Quiz
INSERT INTO Questions (quiz_id, question_text, option_a, option_b, option_c, option_d, correct_option)
VALUES
(1, 'Which SQL command is used to fetch data from a database?', 'SELECT', 'INSERT', 'DELETE', 'UPDATE', 'A'),
(1, 'Which clause is used to filter records?', 'WHERE', 'ORDER BY', 'GROUP BY', 'HAVING', 'A'),
(1, 'Which SQL keyword is used to sort the result set?', 'GROUP BY', 'ORDER BY', 'WHERE', 'JOIN', 'B');

-- Insert Users
INSERT INTO Users (name, email, password, role) VALUES ('Nagaraj', 'nagaraj@example.com', 'pass123', 'User');

-- Simulate a Quiz Attempt
INSERT INTO Quiz_Attempts (user_id, quiz_id, score) VALUES (1, 1, 2);

-- Insert User Answers
INSERT INTO User_Answers (attempt_id, question_id, selected_option) VALUES
(1, 1, 'A'),
(1, 2, 'A'),
(1, 3, 'C');

-- Leaderboard Query
SELECT u.name, q.quiz_title, qa.score
FROM Quiz_Attempts qa
JOIN Users u ON qa.user_id = u.user_id
JOIN Quizzes q ON qa.quiz_id = q.quiz_id
ORDER BY qa.score DESC
LIMIT 10;

-- User Quiz History
SELECT q.quiz_title, qa.score, qa.attempt_date
FROM Quiz_Attempts qa
JOIN Quizzes q ON qa.quiz_id = q.quiz_id
WHERE qa.user_id = 1;

-- Category-wise Average Score
SELECT c.category_name, AVG(qa.score) AS avg_score
FROM Quiz_Attempts qa
JOIN Quizzes q ON qa.quiz_id = q.quiz_id
JOIN Categories c ON q.category_id = c.category_id
GROUP BY c.category_name;

-- Optional: View for Leaderboard
CREATE VIEW Leaderboard AS
SELECT u.name, q.quiz_title, qa.score
FROM Quiz_Attempts qa
JOIN Users u ON qa.user_id = u.user_id
JOIN Quizzes q ON qa.quiz_id = q.quiz_id;

-- Optional: Trigger to Prevent Duplicate User Emails
CREATE TRIGGER prevent_duplicate_email
BEFORE INSERT ON Users
FOR EACH ROW
BEGIN
    IF EXISTS (SELECT 1 FROM Users WHERE email = NEW.email) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Duplicate email not allowed';
    END IF;
END;

-- Optional: Stored Procedure to Calculate and Insert Score
DELIMITER //
CREATE PROCEDURE Calculate_Score(IN attempt INT)
BEGIN
    DECLARE total_score INT DEFAULT 0;

    SELECT COUNT(*) INTO total_score
    FROM User_Answers ua
    JOIN Questions q ON ua.question_id = q.question_id
    WHERE ua.attempt_id = attempt AND ua.selected_option = q.correct_option;

    UPDATE Quiz_Attempts SET score = total_score WHERE attempt_id = attempt;
END //
DELIMITER ;

-- Example: CALL Calculate_Score(1);

-- End of Project Code

-- Seed Categories
INSERT INTO public.categories (name, description, color) VALUES
  ('Mathematics', 'Numbers, algebra, geometry, and more', '#3b82f6'),
  ('Science', 'Physics, chemistry, biology, and earth science', '#22c55e'),
  ('History', 'World history, civilizations, and important events', '#f59e0b'),
  ('Geography', 'Countries, capitals, and physical geography', '#8b5cf6'),
  ('Literature', 'Books, authors, and literary analysis', '#ec4899'),
  ('Technology', 'Computers, programming, and digital systems', '#06b6d4')
ON CONFLICT (name) DO NOTHING;

-- Seed Questions for Mathematics
INSERT INTO public.questions (category_id, question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, points) VALUES
  ((SELECT id FROM public.categories WHERE name = 'Mathematics'), 'What is 15 + 27?', '32', '42', '52', '62', 'B', 'easy', 1),
  ((SELECT id FROM public.categories WHERE name = 'Mathematics'), 'What is the square root of 144?', '10', '11', '12', '13', 'C', 'easy', 1),
  ((SELECT id FROM public.categories WHERE name = 'Mathematics'), 'Solve: 8 x 7 = ?', '48', '54', '56', '64', 'C', 'easy', 1),
  ((SELECT id FROM public.categories WHERE name = 'Mathematics'), 'What is 25% of 200?', '25', '50', '75', '100', 'B', 'medium', 2),
  ((SELECT id FROM public.categories WHERE name = 'Mathematics'), 'If x + 5 = 12, what is x?', '5', '6', '7', '8', 'C', 'medium', 2);

-- Seed Questions for Science
INSERT INTO public.questions (category_id, question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, points) VALUES
  ((SELECT id FROM public.categories WHERE name = 'Science'), 'What is the chemical symbol for water?', 'H2O', 'CO2', 'NaCl', 'O2', 'A', 'easy', 1),
  ((SELECT id FROM public.categories WHERE name = 'Science'), 'Which planet is known as the Red Planet?', 'Venus', 'Mars', 'Jupiter', 'Saturn', 'B', 'easy', 1),
  ((SELECT id FROM public.categories WHERE name = 'Science'), 'What is the largest organ in the human body?', 'Heart', 'Liver', 'Skin', 'Brain', 'C', 'medium', 2),
  ((SELECT id FROM public.categories WHERE name = 'Science'), 'What is the speed of light?', '300,000 km/s', '150,000 km/s', '500,000 km/s', '1,000,000 km/s', 'A', 'hard', 3),
  ((SELECT id FROM public.categories WHERE name = 'Science'), 'Which gas do plants absorb from the atmosphere?', 'Oxygen', 'Nitrogen', 'Carbon Dioxide', 'Hydrogen', 'C', 'easy', 1);

-- Seed Questions for History
INSERT INTO public.questions (category_id, question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, points) VALUES
  ((SELECT id FROM public.categories WHERE name = 'History'), 'In which year did World War II end?', '1943', '1944', '1945', '1946', 'C', 'easy', 1),
  ((SELECT id FROM public.categories WHERE name = 'History'), 'Who was the first President of the United States?', 'Thomas Jefferson', 'John Adams', 'George Washington', 'Benjamin Franklin', 'C', 'easy', 1),
  ((SELECT id FROM public.categories WHERE name = 'History'), 'The Great Wall of China was primarily built to protect against which group?', 'Japanese', 'Mongols', 'Russians', 'Koreans', 'B', 'medium', 2),
  ((SELECT id FROM public.categories WHERE name = 'History'), 'Which ancient civilization built the pyramids?', 'Romans', 'Greeks', 'Egyptians', 'Mayans', 'C', 'easy', 1),
  ((SELECT id FROM public.categories WHERE name = 'History'), 'What year did the Titanic sink?', '1910', '1911', '1912', '1913', 'C', 'medium', 2);

-- Seed Questions for Technology
INSERT INTO public.questions (category_id, question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, points) VALUES
  ((SELECT id FROM public.categories WHERE name = 'Technology'), 'What does HTML stand for?', 'Hyper Text Markup Language', 'High Tech Modern Language', 'Hyper Transfer Markup Language', 'Home Tool Markup Language', 'A', 'easy', 1),
  ((SELECT id FROM public.categories WHERE name = 'Technology'), 'Which company developed the iPhone?', 'Samsung', 'Google', 'Apple', 'Microsoft', 'C', 'easy', 1),
  ((SELECT id FROM public.categories WHERE name = 'Technology'), 'What does CPU stand for?', 'Central Processing Unit', 'Computer Personal Unit', 'Central Program Utility', 'Core Processing Unit', 'A', 'easy', 1),
  ((SELECT id FROM public.categories WHERE name = 'Technology'), 'What programming language is known for its use in web browsers?', 'Python', 'Java', 'JavaScript', 'C++', 'C', 'medium', 2),
  ((SELECT id FROM public.categories WHERE name = 'Technology'), 'What is the main function of RAM?', 'Long-term storage', 'Temporary memory', 'Processing data', 'Displaying graphics', 'B', 'medium', 2);

-- Create sample quizzes
INSERT INTO public.quizzes (title, description, category_id, time_limit, total_questions, passing_score, is_active) VALUES
  ('Basic Mathematics Quiz', 'Test your basic math skills with addition, subtraction, and multiplication', (SELECT id FROM public.categories WHERE name = 'Mathematics'), 15, 5, 60, true),
  ('Science Fundamentals', 'Explore basic science concepts from physics to biology', (SELECT id FROM public.categories WHERE name = 'Science'), 20, 5, 60, true),
  ('World History Basics', 'Journey through important historical events and figures', (SELECT id FROM public.categories WHERE name = 'History'), 20, 5, 60, true),
  ('Tech Knowledge Test', 'How well do you know technology and computers?', (SELECT id FROM public.categories WHERE name = 'Technology'), 15, 5, 60, true);

-- Link questions to quizzes
INSERT INTO public.quiz_questions (quiz_id, question_id, question_order)
SELECT 
  q.id as quiz_id,
  qs.id as question_id,
  ROW_NUMBER() OVER (PARTITION BY q.id ORDER BY qs.created_at) as question_order
FROM public.quizzes q
JOIN public.questions qs ON qs.category_id = q.category_id
WHERE q.title = 'Basic Mathematics Quiz' AND qs.category_id = (SELECT id FROM public.categories WHERE name = 'Mathematics')
LIMIT 5;

INSERT INTO public.quiz_questions (quiz_id, question_id, question_order)
SELECT 
  q.id as quiz_id,
  qs.id as question_id,
  ROW_NUMBER() OVER (PARTITION BY q.id ORDER BY qs.created_at) as question_order
FROM public.quizzes q
JOIN public.questions qs ON qs.category_id = q.category_id
WHERE q.title = 'Science Fundamentals' AND qs.category_id = (SELECT id FROM public.categories WHERE name = 'Science')
LIMIT 5;

INSERT INTO public.quiz_questions (quiz_id, question_id, question_order)
SELECT 
  q.id as quiz_id,
  qs.id as question_id,
  ROW_NUMBER() OVER (PARTITION BY q.id ORDER BY qs.created_at) as question_order
FROM public.quizzes q
JOIN public.questions qs ON qs.category_id = q.category_id
WHERE q.title = 'World History Basics' AND qs.category_id = (SELECT id FROM public.categories WHERE name = 'History')
LIMIT 5;

INSERT INTO public.quiz_questions (quiz_id, question_id, question_order)
SELECT 
  q.id as quiz_id,
  qs.id as question_id,
  ROW_NUMBER() OVER (PARTITION BY q.id ORDER BY qs.created_at) as question_order
FROM public.quizzes q
JOIN public.questions qs ON qs.category_id = q.category_id
WHERE q.title = 'Tech Knowledge Test' AND qs.category_id = (SELECT id FROM public.categories WHERE name = 'Technology')
LIMIT 5;

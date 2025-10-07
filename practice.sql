CREATE TABLE User (
  id		BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  NAME	VARCHAR(100) NOT NULL,
  email	VARCHAR(255) NOT NULL,
  roles	VARCHAR(50),
  UNIQUE KEY uk_user_email (email)
);

CREATE TABLE Post (
  id         BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  title      VARCHAR(255) NOT NULL,
  content    MEDIUMTEXT   NOT NULL,
  createdAt  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  user_id    BIGINT UNSIGNED NOT NULL,
  CONSTRAINT fk_post_user
    FOREIGN KEY (user_id) REFERENCES User(id)
    ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE Comment (
  id         BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  content    TEXT NOT NULL,
  post_id    BIGINT UNSIGNED NOT NULL,
  user_id    BIGINT UNSIGNED NOT NULL,
  CONSTRAINT fk_comment_post
    FOREIGN KEY (post_id) REFERENCES Post(id)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_comment_user
    FOREIGN KEY (user_id) REFERENCES User(id)
    ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE Category (
  id    BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  name  VARCHAR(100) NOT NULL,
  UNIQUE KEY uk_category_name (name)
);

CREATE TABLE PostCategory (
  post_id     BIGINT UNSIGNED NOT NULL,
  category_id BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (post_id, category_id),
  CONSTRAINT fk_pc_post
    FOREIGN KEY (post_id) REFERENCES Post(id)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_pc_category
    FOREIGN KEY (category_id) REFERENCES Category(id)
    ON UPDATE CASCADE ON DELETE RESTRICT
);

INSERT INTO user VALUES
(1, 'Alice Nguyen', 'alice@gmail.com', 'USER'),
(2, 'Bob Tran', 'bob@yahoo.com', 'USER'),
(3, 'Charlie Le', 'charlie@gmail.com', 'ADMIN'),
(4, 'David Pham', 'david@outlook.com', 'USER'),
(5, 'Emma Vu', 'emma@gmail.com', 'USER'),
(6, 'Frank Ho', 'frank@hotmail.com', 'EDITOR'),
(7, 'Grace Huynh', 'grace@company.com', 'USER'),
(8, 'Henry Dao', 'henry@gmail.com', 'ADMIN'),
(9, 'Ivy Vo', 'ivy@yahoo.com', 'USER'),
(10, 'Jackie Ngo', 'jackie@gmail.com', 'USER');

-- ========================================
-- CATEGORIES
-- ========================================

INSERT INTO category VALUES
(1, 'Technology'),
(2, 'Lifestyle'),
(3, 'Tech Trends'),
(4, 'Food'),
(5, 'Travel'),
(6, 'Sports');

-- ========================================
-- POSTS
-- ========================================

INSERT INTO post VALUES
(1, 'Introduction to Java', 'Learn Java basics', '2025-01-02 10:00:00', 1),
(2, 'Exploring Spring Boot', 'Building REST APIs', '2025-01-05 09:15:00', 1),
(3, 'My Travel to Da Nang', 'Beautiful beach trip', '2025-02-10 08:30:00', 2),
(4, 'Tech Trends 2025', 'AI, Cloud, and Edge', '2025-03-12 13:45:00', 3),
(5, 'Favorite Recipes', 'Homemade pizza recipe', '2025-03-15 18:20:00', 4),
(6, 'Healthy Living Tips', 'Sleep and diet habits', '2025-03-20 07:30:00', 5),
(7, 'Java Streams Deep Dive', 'Functional programming', '2025-03-22 16:10:00', 1),
(8, 'Climbing in Sapa', 'Challenging mountain adventure', '2025-04-01 08:00:00', 6),
(9, 'Best Restaurants in HCMC', 'Top 10 food spots', '2025-04-03 17:10:00', 4),
(10, 'Football World Cup 2026', 'Predictions and teams', '2025-04-10 20:45:00', 7),
(11, 'Advanced Python Tricks', 'Generators and decorators', '2025-04-18 09:00:00', 8),
(12, 'Travel Photography', 'Tips for amazing photos', '2025-04-22 11:20:00', 9);

-- ========================================
-- COMMENTS
-- ========================================

INSERT INTO comment VALUES
(1, 'Great article!', 1, 2),
(2, 'I learned a lot', 1, 3),
(3, 'Nice post', 2, 4),
(4, 'Thanks for sharing', 2, 5),
(5, 'Awesome!', 3, 1),
(6, 'Love Da Nang', 3, 5),
(7, 'Very helpful', 4, 2),
(8, 'Interesting trends', 4, 5),
(9, 'I will try this recipe', 5, 3),
(10, 'Great idea!', 6, 4),
(11, 'Can you share more?', 7, 5),
(12, 'Helpful explanation', 7, 2),
(13, 'Cool content', 7, 3),
(14, 'I like this one', 7, 4),
(15, 'Thanks!', 7, 1),
(16, 'Loved it!', 8, 6),
(17, 'Amazing experience', 8, 7),
(18, 'Nice travel guide', 3, 8),
(19, 'Delicious places!', 9, 2),
(20, 'So hungry now!', 9, 9),
(21, 'Go Vietnam!', 10, 1),
(22, 'Good prediction', 10, 3),
(23, 'Interesting topic', 10, 5),
(24, 'Cool write-up', 11, 4),
(25, 'Python is great', 11, 1),
(26, 'Good info', 11, 10),
(27, 'Love the pics', 12, 2),
(28, 'Need more camera tips', 12, 9),
(29, 'Beautiful shots', 12, 7),
(30, 'Inspiring!', 12, 5);

-- ========================================
-- POST_CATEGORY (many-to-many)
-- ========================================

INSERT INTO post_category VALUES
(1,1), (1,3),
(2,1), (2,3),
(3,5),
(4,1), (4,3),
(5,4),
(6,2),
(7,1), (7,3),
(8,5), (8,6),
(9,4), (9,2),
(10,6), (10,1),
(11,1), (11,3),
(12,5), (12,2);

-- 1
SELECT * FROM user;

-- 2
SELECT * FROM user WHERE email LIKE '%gmail.com'

-- 3
SELECT * FROM post WHERE user_id = 1;

-- 4
SELECT COUNT(id) posts_count FROM post;

-- 5
SELECT * FROM comment ORDER BY id DESC;

-- 6
SELECT * FROM post ORDER BY createdAt DESC LIMIT 5;

-- 7
SELECT * FROM category WHERE `name` LIKE 'Tech%';

-- 8
SELECT u.*, COALESCE(p.cnt,0) posts_count
FROM user u
LEFT JOIN (
	SELECT user_id, COUNT(*) cnt
	FROM post
		GROUP BY user_id
) p ON p.user_id = u.id;
	
-- 9
SELECT p.*, c.cnt comments_count
FROM post p
INNER JOIN (
	SELECT post_id, COUNT(*) cnt
	FROM comment
	GROUP BY post_id
	HAVING cnt > 3
) c ON c.post_id = p.id;

-- 10
SELECT u.*
FROM user u
LEFT JOIN (
	SELECT DISTINCT user_id 
	FROM post
) p ON u.id = p.user_id 
WHERE p.user_id IS NULL;

-- 11
SELECT *
FROM post
WHERE content LIKE '%java%' OR title LIKE '%java%';

-- 12
SELECT u.*, COALESCE(c.cnt, 0) comments_count
FROM user u
LEFT JOIN (
	SELECT user_id, COUNT(*) cnt
	FROM comment
	GROUP BY user_id
) c ON c.user_id = u.id;
		
-- 13
SELECT p.*
FROM post p
INNER JOIN (
	SELECT user_id, MAX(createdAt) lastest_post
	FROM post 
	GROUP BY user_id
) lp ON p.user_id = lp.user_id AND p.createdAt = lp.lastest_post

-- 14
SELECT u.*
FROM user u
INNER JOIN (
	SELECT p.user_id
	FROM post p
	INNER JOIN (
		SELECT pc.post_id
		FROM post_category pc
		INNER JOIN category c ON pc.category_id = c.id AND c.name = 'Technology'
	) sp ON p.id = sp.post_id
) r ON r.user_id = u.id;

-- 15
SELECT user_id, COUNT(*) cnt
FROM post
GROUP BY user_id
ORDER BY cnt DESC;
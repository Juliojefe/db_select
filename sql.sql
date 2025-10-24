DROP TABLE IF EXISTS `authors`;
CREATE TABLE `authors` (
  `authorId` MEDIUMINT NOT NULL AUTO_INCREMENT,
  `firstName` VARCHAR(25) COLLATE utf8_unicode_ci NOT NULL,
  `lastName` VARCHAR(25) COLLATE utf8_unicode_ci NOT NULL,
  `dob` DATE NOT NULL,
  `dod` DATE DEFAULT NULL,
  `sex` CHAR(1) COLLATE utf8_unicode_ci NOT NULL,
  `profession` VARCHAR(50) COLLATE utf8_unicode_ci NOT NULL,
  `country` VARCHAR(25) COLLATE utf8_unicode_ci NOT NULL,
  `portrait` VARCHAR(200) COLLATE utf8_unicode_ci NOT NULL,
  `biography` VARCHAR(500) COLLATE utf8_unicode_ci NOT NULL,
  PRIMARY KEY (`authorId`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

INSERT INTO `authors` 
(`authorId`, `firstName`, `lastName`, `dob`, `dod`, `sex`, `profession`, `country`, `portrait`, `biography`) VALUES
(1, 'Albert', 'Einstein', '1879-03-14', '1955-04-18', 'M', 'Theoretical physicist', 'Germany', 'https://upload.wikimedia.org/wikipedia/commons/thumb/d/d3/Albert_Einstein_Head.jpg/900px-Albert_Einstein_Head.jpg', 'Albert Einstein was born at Ulm, in Württemberg, Germany, on March 14, 1879. In 1901, after gaining his diploma, he acquired Swiss citizenship and, as he was unable to find a teaching post, he accepted a position as technical assistant in the Swiss Patent Office. In 1905 he obtained his doctor’s degree. Einstein always appeared to have a clear view of the problems of physics and the determination to solve them.'),
(2, 'Agatha', 'Christie', '1890-09-15', '1976-01-12', 'F', 'Writer', 'United Kingdom', 'http://www.gstatic.com/tv/thumb/persons/323/323_v9_ba.jpg', 'Dame Agatha Mary Clarissa Christie, Lady Mallowan, DBE was an English writer. She is known for her 66 detective novels and 14 short story collections, particularly those revolving around her fictional detectives Hercule Poirot and Miss Marple.'),
(3, 'Marie', 'Curie', '1867-11-07', '1934-07-04', 'F', 'Physicist', 'Poland', 'https://upload.wikimedia.org/wikipedia/commons/7/7e/Marie_Curie_c1920.jpg', 'Marie Curie was a French-Polish physicist and chemist famous for her work researching radioactivity.'),
(4, 'Abraham', 'Lincoln', '1809-02-12', '1865-04-15', 'M', 'US President', 'USA', 'https://upload.wikimedia.org/wikipedia/commons/a/ab/Abraham_Lincoln_O-77_matte_collodion_print.jpg', 'Abraham Lincoln was the 16th president of the United States and is regarded as one of America\'s greatest heroes due to his role as savior of the Union and emancipator of slaves.'),
(5, 'Mohandas', 'Gandhi', '1869-10-02', '1948-01-30', 'M', 'Indian lawyer', 'India', 'https://upload.wikimedia.org/wikipedia/commons/d/d1/Portrait_Gandhi.jpg', 'Gandhi was an anti-colonial nationalist and political ethicist, who believed in nonviolent resistance which led to a successful campaign for India\'s independence from British rule in August, 1947.'),
(6, 'Helen', 'Keller', '1880-06-27', '1968-01-30', 'F', 'Author', 'USA', 'https://upload.wikimedia.org/wikipedia/commons/3/3e/Helen_Keller_circa_1920_-_restored.jpg', 'Helen Adams Keller (June 27, 1880 – June 1, 1968) was an American author, political activist, and lecturer. She was the first deaf-blind person to earn a Bachelor of Arts degree.'),
(7, 'Benjamin', 'Franklin', '1706-01-17', '1790-06-16', 'M', 'Scientist', 'USA', 'https://upload.wikimedia.org/wikipedia/commons/8/87/Joseph_Siffrein_Duplessis_-_Benjamin_Franklin_-_Google_Art_Project.jpg', 'Benjamin Franklin was America’s scientist, inventor, politician, philanthropist and businessman. He is best known as one of our Founding Fathers.');

DROP TABLE IF EXISTS `quotes`;
CREATE TABLE `quotes` (
  `quoteId` MEDIUMINT NOT NULL AUTO_INCREMENT,
  `quote` VARCHAR(200) COLLATE utf8_unicode_ci NOT NULL,
  `authorId` SMALLINT NOT NULL,
  `category` VARCHAR(200) COLLATE utf8_unicode_ci NOT NULL,
  `likes` INT DEFAULT NULL,
  PRIMARY KEY (`quoteId`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- All quotes ordered alphabetically (A-Z)
SELECT quoteId, quote, likes 
FROM quotes
ORDER BY quote ASC;

-- All quotes with the word "life"
SELECT quoteId, quote, likes 
FROM quotes
WHERE quote LIKE '%life%';

-- Quotes with likes between 50 and 100 (ordered by number of likes)
SELECT quoteId, quote, likes 
FROM quotes
WHERE likes >= 50 AND likes <= 100
ORDER BY likes ASC;
-- ORDER BY likes DESC;

-- Top three quotes (most liked)
SELECT quoteId, quote, likes 
FROM quotes
ORDER BY likes ASC
LIMIT 3;

-- Authors' photos
SELECT portrait
FROM authors;

INSERT INTO `quotes` (`quoteId`, `quote`, `authorId`, `category`, `likes`) VALUES
(1, 'Try not to become a man of success, but rather try to become a man of value.', 1, 'Inspirational', 19),
(2, 'Life is like riding a bicycle. To keep your balance you must keep moving.', 1, 'Motivational', 20),
(3, 'You cannot hope to build a better world without improving the individuals.', 3, 'Life', 100),
(4, 'Never memorize something that you can look up.', 1, 'Life', 130),
(5, 'Stay away from negative people they have a problem for every solution.', 1, 'Inspirational', 45),
(6, 'In a gentle way you can shake the world.', 5, 'Inspirational', 27),
(7, 'The future depends on what you do today.', 5, 'Inspirational', 84),
(8, 'A man is but the product of his thoughts; what he thinks, he becomes.', 2, 'Wisdom', 45),
(11, 'Those who deny freedom to others, deserve it not for themselves.', 4, 'Freedom', 156),
(12, 'Non-cooperation with evil is as much a duty as is cooperation with good.', 5, 'Moral', 25),
(13, 'Imagination is more important than knowledge.', 1, 'Inspirational', 56),
(14, 'Two things are infinite: the universe and human stupidity; and I\'m not sure about the universe.', 4, 'Wisdom', 46),
(15, 'I have no special talents. I am only passionately curious.', 1, 'Motivational', 93),
(16, 'Have no fear of perfection; you\'ll never reach it.', 3, 'Wisdom', 14),
(17, 'When you reach the end of your rope, tie a knot and hang on.', 5, 'Wisdom', 46),
(18, 'Most folks are about as happy as they make their minds up to be.', 4, 'Inspirational', 19),
(19, 'Nothing in life is to be feared, it is only to be understood.', 3, 'Inspirational', 84),
(20, 'Few are those who see with their own eyes and feel with their own hearts.', 1, 'Wisdom', 46),
(21, 'Whatever you are, be a good one.', 4, 'Inspirational', 43),
(22, 'Love your Enemies, for they tell you your Faults.', 4, 'Inspirational', 30),
(23, 'Unthinking respect for authority is the greatest enemy of the truth.', 1, 'Moral', 57),
(24, 'Words had become to him a means of obscuring facts — not of revealing them.', 2, 'Life', 78),
(26, 'Insanity: doing the same thing over and over again and expecting different results.', 1, 'Inspirational', 37),
(27, 'Those who would give up essential Liberty, to purchase a little temporary Safety, deserve neither Liberty nor Safety.', 7, 'Inspirational', 132),
(28, 'One of the luckiest things that can happen to you in life is to have a happy childhood.', 2, 'Wisdom', 15),
(29, 'Character cannot be developed in ease and quiet. Only through experience of trial and suffering can the soul be strengthened.', 6, 'Wisdom', 78),
(30, 'Don’t throw stones at your neighbors, if your own windows are glass.', 7, 'Wisdom', 83),
(31, 'One doesn\'t recognize the really important moments in one\'s life until it\'s too late.', 2, 'Wisdom', 36),
(32, 'Your success and happiness lies in you. Resolve to keep happy.', 6, 'Inspirational', 86);

SELECT authorId, firstName FROM authors WHERE profession = "Physicist";
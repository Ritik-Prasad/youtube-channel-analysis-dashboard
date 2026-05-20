create database youtube_analysis;
use youtube_analysis;
CREATE TABLE youtube_channels (
    Youtuber VARCHAR(255),
    Subscribers BIGINT,
    VideoViews BIGINT,
    VideoCount INT,
    Category VARCHAR(100),
    Started YEAR
);
LOAD DATA LOCAL INFILE 'D:/youtube_channels.csv'
INTO TABLE youtube_channels
CHARACTER SET latin1
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
SET GLOBAL local_infile = 1;

SELECT COUNT(*) FROM youtube_channels;

Select Youtuber, Subscribers
from youtube_channels
order by Subscribers desc;

Drop table youtube_channels;

CREATE TABLE youtube_channels (
    RankID INT,
    Youtuber VARCHAR(255),
    Subscribers BIGINT,
    VideoViews BIGINT,
    VideoCount INT,
    Category VARCHAR(100),
    Started YEAR
);

LOAD DATA LOCAL INFILE 'D:/youtube_channels.csv'
INTO TABLE youtube_channels
CHARACTER SET latin1
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT *
FROM youtube_channels
LIMIT 10;

select Youtuber, Subscribers
from youtube_channels
order by Subscribers desc
limit 10;

select Youtuber, VideoViews
from youtube_channels
order by VideoViews desc
limit 10;

SELECT Category,
       COUNT(*) AS total_channels
FROM youtube_channels
GROUP BY Category
ORDER BY total_channels DESC;

Alter table youtube_channels
add column Viewspervideo bigint;

UPDATE youtube_channels
SET Viewspervideo =
    CASE
        WHEN VideoCount > 0
        THEN VideoViews / VideoCount
        ELSE 0
    END;
SET SQL_SAFE_UPDATES = 0;
    
Alter table youtube_channels
add column channelAge int;
    
UPDATE youtube_channels
SET ChannelAge = 2026 - Started;

SELECT Youtuber,
       Viewspervideo
FROM youtube_channels
WHERE VideoCount > 0
ORDER BY Viewspervideo DESC
LIMIT 10;

SELECT Youtuber,
       Category,
       Subscribers,
       VideoViews,
       ChannelAge
FROM youtube_channels
ORDER BY ChannelAge DESC;

SELECT Youtuber,
       Subscribers,
       ChannelAge
FROM youtube_channels
ORDER BY ChannelAge DESC, Subscribers DESC
LIMIT 10;

SELECT Category,
       SUM(Subscribers) AS TotalSubscribers
FROM youtube_channels
GROUP BY Category
ORDER BY TotalSubscribers DESC;

SELECT Category,
       ROUND(AVG(VideoViews / VideoCount),0) AS AvgViewsPerVideo
FROM youtube_channels
WHERE VideoCount > 0
GROUP BY Category
ORDER BY AvgViewsPerVideo DESC;
DELIMITER $$

CREATE PROCEDURE GetWatchHistoryBySubscriber(IN sub_id INT)
BEGIN
    SELECT sh.Title AS ShowTitle,
           wh.WatchTime AS MinutesWatched
    FROM WatchHistory wh
    INNER JOIN Shows sh ON sh.ShowID = wh.ShowID
    WHERE wh.SubscriberID = sub_id;
END$$

DELIMITER ;

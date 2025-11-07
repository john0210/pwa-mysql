ALTER	TABLE	users AUTO_INCREMENT	= 1;			
START	TRANSACTION;
INSERT INTO	users (`username`, authflg, birthday, created_at)
VALUES ('green', '0', '2024-01-26', '2024-01-26 10:51:27')
;	
COMMIT;

CREATE TABLE rankmanagement(
    rank_id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT
    ,user_id INT UNSIGNED NOT NULL
    ,`rankname` VARCHAR(30) NOT NULL COMMENT '랭크이름'
);

ALTER	TABLE	rankmanagement AUTO_INCREMENT	= 1;			
START	TRANSACTION;
INSERT INTO	rankmanagement (user_id, `rankname`)
VALUES ('1', 'manager')
;	
COMMIT;

ALTER	TABLE rankmanagement (
    FOREIGN KEY (user_id) REFERENCES users(userid)
);

ALTER	TABLE	rankmanagement
	ADD CONSTRAINT	fk_rankmanagement_user_id
		FOREIGN KEY	(user_id)
		REFERENCES users(userid)
;		


SELECT 
	rankmanagement.rankname
	,users.birthday
	,users.username
FROM users
   JOIN rankmanagement
      ON users.userid = rankmanagement.user_id
;
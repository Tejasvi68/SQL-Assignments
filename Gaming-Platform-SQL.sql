Create database Gaming

use Gaming


create table players 
(player_id  int primary key identity(1,1),
username varchar(50) not null unique,
email varchar(100) not null unique,
full_name varchar(100) not null,
country varchar(50) not null,
registration_date date default GETDATE(),
level int default(1) check(level >= 1),
coins int default(0) check(coins >= 0),
status varchar(20) check(status IN ('Active','Banned','Inactive')))

create table games 
(game_id int primary key identity(1,1),
game_name varchar(100) not null unique,
genre varchar(50) not null,
release_date date not null,
developer varchar(100) not null,
rating decimal(2,1) CHECK (rating >= 1.0 AND rating <= 5.0),
price decimal(8,2) default(0.00) check(price >=0),
downloads int default (0) check(downloads >= 0))

create table matches 
(match_id int primary key identity(1,1),
player_id int,
game_id int,
match_date datetime default GETDATE(),
score int not null check(score >= 0),
duration_min int not null check(duration_min > 0),
result varchar(10) check(result in('Win','Loss','Draw')),
mode varchar(20) check(mode in('Solo','Duo','Squad','Team')),
   FOREIGN KEY (player_id) REFERENCES players(player_id),
    FOREIGN KEY (game_id) REFERENCES games(game_id))
       

  
  create table tournaments
  (tournament_id int primary key identity(1,1),
  tournament_name varchar(100) not null,
  game_id int,
  start_date date not null,
  end_date date not null,
  prize_pool decimal(10,2) not null check(prize_pool > 0),
  winner_id int,
  status varchar(20) check(status in('upcoming','ongoing','completed')),
  foreign key (game_id) references games(game_id),
  foreign key (winner_id) references players(player_id))

  create table achievements
  (achievement_id int primary key identity(1,1),
  player_id int ,
  game_id int,
  achievement_name varchar(100) not null,
  description text default(null) ,
  earned_date date default GETDATE(),
  rarity varchar(20) check(rarity in('Common','Rare','Epic','Legendary')),
  foreign key (player_id) references players(player_id),
  foreign key (game_id) references games(game_id))

  create table purchases
  (purchase_id int primary key identity(1,1),
  player_id int,
  game_id int,
  item_name varchar(100) not null,
  amount decimal(8,2) not null check(amount>0),
  purchase_date datetime default CURRENT_TIMESTAMP,
  payment_method varchar(20) check(payment_method in('Card','UPI','Wallet','PayPal')),
   foreign key (player_id) references players(player_id),
  foreign key (game_id) references games(game_id))


 

INSERT INTO players
(username, email, full_name, country, registration_date, level, coins, status)
VALUES
('ProGamer123','progamer123@gmail.com','Aarav Sharma','India','2021-03-15',45,12500,'Active'),
('NinjaKiller','ninjakiller@yahoo.com','Rohan Verma','India','2021-06-20',38,9800,'Active'),
('LegendSlayer','legendslayer@gmail.com','Priya Mehta','India','2021-09-10',52,18400,'Active'),
('DragonMaster','dragonmaster@hotmail.com','Vikram Singh','India','2022-01-05',41,11200,'Active'),
('ShadowHunter','shadowhunter@gmail.com','Ananya Iyer','India','2022-03-18',29,6500,'Active'),
('BlazeKing','blazeking@outlook.com','Karan Kapoor','India','2022-05-22',35,8900,'Active'),
('StormRider','stormrider@gmail.com','Divya Nair','India','2022-08-14',48,15300,'Active'),
('PhantomStrike','phantomstrike@yahoo.com','Rahul Desai','India','2022-10-03',33,7400,'Active'),
('ThunderBolt','thunderbolt@gmail.com','Sneha Patel','India','2022-12-11',27,5200,'Active'),
('IronFist','ironfist@gmail.com','Arjun Reddy','India','2023-02-08',50,17600,'Active'),
('WolfPack','wolfpack@gmail.com','James Carter','USA','2023-04-15',44,13100,'Active'),
('VenomStrike','venomstrike@yahoo.com','Emily Watson','USA','2023-06-20',39,10500,'Active'),
('TitanSlayer','titanslayer@gmail.com','Ahmed Al-Rashid','UAE','2023-08-05',31,7100,'Active'),
('GhostRider','ghostrider@outlook.com','Sarah Johnson','UK','2023-09-12',36,9200,'Active'),
('FireFox','firefox@gmail.com','Siddharth Joshi','India','2023-10-18',42,12800,'Active'),
('NoobPlayer','noobplayer@gmail.com','Nisha Agarwal','India','2020-05-10',3,150,'Inactive'),
('CyberNinja','cyberninja@yahoo.com','Riya Malhotra','India','2023-11-25',26,4800,'Active'),
('VortexKing','vortexking@gmail.com','Suresh Babu','India','2024-01-08',22,3500,'Active'),
('ApexPredator','apexpredator@hotmail.com','Kavitha Menon','India','2024-02-14',19,2400,'Active'),
('SilverBullet','silverbullet@gmail.com','Pooja Gupta','India','2024-03-05',15,1800,'Active'),
('HackerPro','hackerpro@gmail.com','John Smith','USA','2022-07-20',40,11000,'Banned'),
('EliteSniper','elitesniper@yahoo.com','Michael Brown','USA','2023-05-10',37,9500,'Active'),
('MysticWarrior','mysticwarrior@gmail.com','Lakshmi Rao','India','2023-12-02',24,4200,'Active'),
('AlphaWolf','alphawolf@outlook.com','David Lee','Australia','2024-01-20',18,2200,'Active'),
('InactiveUser','inactiveuser@gmail.com','Amit Trivedi','India','2020-02-15',2,50,'Inactive')



INSERT INTO games
(game_name, genre, release_date, developer, rating, price, downloads)
VALUES
('Battleground Elite','Action','2020-05-15','Epic Studios',4.5,0.00,5000000),
('Legends Arena','MOBA','2019-08-20','Riot Games',4.7,0.00,8000000),
('War Strategy Pro','Strategy','2021-03-10','Paradox Interactive',4.3,799.00,1200000),
('Fantasy Quest','RPG','2020-11-25','CD Projekt',4.8,1499.00,3500000),
('Speed Racer X','Racing','2021-06-18','Electronic Arts',4.2,599.00,2000000),
('Zombie Survival','Horror','2019-10-31','Capcom',4.4,899.00,2800000),
('Cricket Champion','Sports','2022-04-01','Big Ant Studios',4.0,399.00,1500000),
('Chess Grandmaster','Board Game','2018-07-14','Chess.com',4.6,0.00,4500000),
('Space Invaders HD','Arcade','2020-09-05','Atari',3.9,199.00,800000),
('City Builder Deluxe','Simulation','2021-01-20','Colossal Order',4.5,999.00,1800000),
('Puzzle Master 2023','Puzzle','2023-02-14','King Games',4.3,0.00,6000000),
('Ninja Warrior','Action','2022-08-10','Ubisoft',4.4,1299.00,2200000),
('Galactic Wars','Sci-Fi','2020-12-01','Bungie',4.6,1999.00,3000000),
('Farm Tycoon','Simulation','2021-05-30','Zynga',3.8,0.00,3200000),
('Hero Legends','RPG','2023-07-22','Square Enix',4.7,1799.00,2500000)



INSERT INTO matches
(player_id, game_id, match_date, score, duration_min, result, mode)
VALUES
(1,1,'2024-01-05 14:30:00',2450,35,'Win','Squad'),
(1,2,'2024-01-08 18:00:00',1820,42,'Win','Team'),
(2,1,'2024-01-10 20:15:00',1950,38,'Loss','Squad'),
(3,4,'2024-01-12 19:00:00',3800,120,'Win','Solo'),
(3,2,'2024-01-15 21:30:00',2100,45,'Win','Team'),
(4,3,'2024-01-18 16:00:00',1500,90,'Draw','Solo'),
(5,6,'2024-01-20 22:00:00',980,55,'Loss','Duo'),
(6,1,'2024-01-22 15:45:00',2200,40,'Win','Squad'),
(7,4,'2024-01-25 17:30:00',4200,110,'Win','Solo'),
(8,5,'2024-01-28 19:00:00',1650,25,'Loss','Solo'),
(9,2,'2024-02-01 20:00:00',1400,38,'Loss','Team'),
(10,1,'2024-02-03 14:00:00',2800,42,'Win','Squad'),
(10,4,'2024-02-05 18:30:00',3950,115,'Win','Solo'),
(11,13,'2024-02-08 21:00:00',3200,75,'Win','Solo'),
(12,2,'2024-02-10 19:30:00',2300,48,'Win','Team'),
(13,1,'2024-02-12 16:00:00',2050,36,'Win','Squad'),
(14,6,'2024-02-15 22:30:00',1100,60,'Loss','Duo'),
(15,3,'2024-02-18 17:00:00',1700,85,'Draw','Solo'),
(1,12,'2024-02-20 20:00:00',2900,50,'Win','Solo'),
(2,4,'2024-02-22 19:00:00',3600,105,'Win','Solo'),
(3,1,'2024-02-25 15:30:00',2650,44,'Win','Squad'),
(5,8,'2024-02-28 18:00:00',850,30,'Draw','Solo'),
(7,2,'2024-03-01 21:00:00',2400,50,'Win','Team'),
(10,13,'2024-03-03 20:00:00',3500,70,'Win','Solo'),
(11,1,'2024-03-05 16:30:00',2150,39,'Win','Squad'),
(12,4,'2024-03-08 19:30:00',3750,108,'Win','Solo'),
(15,6,'2024-03-10 22:00:00',1250,58,'Loss','Duo'),
(17,2,'2024-03-12 20:30:00',1600,40,'Loss','Team'),
(18,1,'2024-03-15 17:00:00',1850,35,'Loss','Squad'),
(19,5,'2024-03-18 19:00:00',1450,22,'Loss','Solo'),
(20,11,'2024-03-20 18:00:00',650,20,'Loss','Solo'),
(22,1,'2024-03-22 15:00:00',2550,41,'Win','Squad'),
(23,2,'2024-03-24 20:00:00',1750,43,'Loss','Team'),
(1,13,'2024-03-26 21:00:00',3400,72,'Win','Solo'),
(3,12,'2024-03-28 19:00:00',3100,55,'Win','Solo'),
(6,4,'2024-03-30 18:00:00',3850,112,'Win','Solo'),
(7,1,'2024-04-01 16:00:00',2750,43,'Win','Squad'),
(10,2,'2024-04-03 20:30:00',2500,47,'Win','Team'),
(11,4,'2024-04-05 19:30:00',4000,118,'Win','Solo'),
(15,1,'2024-04-08 17:30:00',2350,38,'Win','Squad')


INSERT INTO tournaments
(tournament_name, game_id, start_date, end_date, prize_pool, winner_id, status)
VALUES
('Battleground World Cup 2023',1,'2023-12-01','2023-12-15',500000.00,10,'completed'),
('Legends Arena Championship',2,'2024-01-10','2024-01-25',750000.00,3,'completed'),
('Fantasy Quest Masters',4,'2024-02-05','2024-02-20',1000000.00,7,'completed'),
('Galactic Wars Invitational',13,'2024-03-01','2024-03-15',800000.00,11,'completed'),
('Speed Racer X Grand Prix',5,'2024-03-20','2024-03-28',300000.00,1,'completed'),
('War Strategy Elite League',3,'2024-04-01','2024-04-30',400000.00,NULL,'ongoing'),
('Ninja Warrior Pro Series',12,'2024-04-10','2024-04-25',600000.00,NULL,'ongoing'),
('Cricket Champion IPL',7,'2024-05-01','2024-05-31',350000.00,NULL,'upcoming'),
('Hero Legends World Finals',15,'2024-06-01','2024-06-15',1200000.00,NULL,'upcoming'),
('Battleground Asia Cup',1,'2024-07-01','2024-07-20',450000.00,NULL,'upcoming')


INSERT INTO achievements
(player_id, game_id, achievement_name, description, earned_date, rarity)
VALUES
(1,1,'First Blood','Get your first kill','2024-01-05','Common'),
(1,1,'Victory Royale','Win your first match','2024-01-05','Rare'),
(1,2,'Pentakill Master','Eliminate 5 enemies in one match','2024-01-08','Epic'),
(3,4,'Dragon Slayer','Defeat the ancient dragon','2024-01-12','Legendary'),
(3,2,'Team Player','Win 10 team matches','2024-01-15','Rare'),
(7,4,'Legendary Hero','Complete the main storyline','2024-01-25','Legendary'),
(10,1,'Sharpshooter','Achieve 90% accuracy','2024-02-03','Epic'),
(10,4,'Treasure Hunter','Find all hidden treasures','2024-02-05','Rare'),
(10,13,'Galactic Commander','Win 5 space battles','2024-02-08','Epic'),
(11,13,'Space Ace','Complete all missions','2024-02-08','Legendary'),
(12,2,'Support Hero','Assist teammates 100 times','2024-02-10','Rare'),
(1,12,'Stealth Master','Complete 10 missions undetected','2024-02-20','Epic'),
(2,4,'Quest Completionist','Finish all side quests','2024-02-22','Legendary'),
(3,1,'Survival Expert','Survive for 30 minutes','2024-02-25','Rare'),
(6,4,'Master of Magic','Learn all spells','2024-03-30','Epic'),
(7,1,'Squad Leader','Lead your team to 20 victories','2024-04-01','Epic'),
(11,1,'Demolition Expert','Destroy 50 vehicles','2024-03-05','Rare'),
(11,4,'Champion of the Realm','Defeat all bosses','2024-04-05','Legendary'),
(15,6,'Zombie Killer','Eliminate 1000 zombies','2024-03-10','Epic'),
(1,13,'Star Pilot','Win 10 galactic races','2024-03-26','Rare'),
(3,12,'Shadow Assassin','Complete all assassination contracts','2024-03-28','Legendary'),
(5,8,'Chess Grandmaster','Win 50 chess matches','2024-02-28','Rare'),
(7,2,'MVP Champion','Win MVP award 5 times','2024-03-01','Epic'),
(10,2,'Tactician','Execute perfect strategies 20 times','2024-04-03','Epic'),
(12,4,'Artifact Collector','Collect all legendary artifacts','2024-03-08','Legendary'),
(15,1,'Survivor','Win with last man standing','2024-04-08','Rare'),
(6,1,'Winning Streak','Win 5 matches consecutively','2024-01-22','Epic'),
(8,5,'Speed Demon','Complete race under 2 minutes','2024-01-28','Rare'),
(13,1,'Grenade Master','Eliminate 10 enemies with grenades','2024-02-12','Rare'),
(22,1,'Headshot King','Achieve 100 headshots','2024-03-22','Epic')



INSERT INTO purchases
(player_id, game_id, item_name, amount, purchase_date, payment_method)
VALUES
(1,1,'Battle Pass Season 5',499.00,'2024-01-10 10:00:00','UPI'),
(1,4,'Legendary Sword Pack',1299.00,'2024-01-15 14:30:00','Card'),
(3,2,'Champion Skin Bundle',799.00,'2024-01-20 18:00:00','UPI'),
(3,4,'Dragon Mount DLC',1999.00,'2024-02-01 11:00:00','Card'),
(7,4,'Ultimate Weapon Pack',2499.00,'2024-02-08 16:00:00','Card'),
(10,1,'Elite Sniper Skin',599.00,'2024-02-15 19:00:00','UPI'),
(10,13,'Spaceship Upgrade',1499.00,'2024-02-20 20:30:00','Wallet'),
(11,1,'Tactical Gear Set',899.00,'2024-02-25 15:00:00','Card'),
(11,13,'Galactic Expansion Pack',1799.00,'2024-03-01 17:00:00','Card'),
(12,2,'Hero Collection',999.00,'2024-03-05 12:00:00','UPI'),
(12,4,'Magic Spell Book',1199.00,'2024-03-10 14:00:00','PayPal'),
(15,1,'Legendary Outfit',699.00,'2024-03-12 18:30:00','UPI'),
(15,6,'Survival Kit Pro',499.00,'2024-03-15 20:00:00','Card'),
(1,12,'Ninja Costume Pack',899.00,'2024-03-18 16:00:00','UPI'),
(2,4,'Artifact Bundle',1599.00,'2024-03-20 19:00:00','Card'),
(6,4,'Enchanted Armor Set',1899.00,'2024-03-22 11:00:00','Card'),
(7,1,'Elite Battle Pass',799.00,'2024-03-25 17:30:00','UPI'),
(3,12,'Shadow Assassin Bundle',1399.00,'2024-03-28 15:00:00','Wallet'),
(10,4,'Legendary Mount Pack',2199.00,'2024-04-01 13:00:00','Card'),
(11,4,'Ultimate Power Boost',999.00,'2024-04-05 18:00:00','UPI'),
(13,1,'Weapon Skin Collection',599.00,'2024-02-18 16:00:00','UPI'),
(17,2,'Champion Emote Pack',299.00,'2024-03-14 19:00:00','Wallet'),
(22,1,'Pro Player Bundle',1499.00,'2024-03-26 14:00:00','Card'),
(5,6,'Zombie Apocalypse DLC',799.00,'2024-02-05 21:00:00','UPI'),
(14,6,'Horror Survival Pack',699.00,'2024-02-20 22:30:00','PayPal')



--12. Insert 2 games into the games table: one Action game and one Strategy game with different developers and ratings

Insert Into games
(game_name,genre,release_date,developer,rating,price,downloads)
Values
('Battle Warriors','Action','2024-04-01','Game Studio',4.5,799,100000),
('Empire Builder','Strategy','2024-04-05','Strategy Works',4.2,999,80000)


--13. Insert 5 match records into the matches table for different players and games with varying scores, durations, and results

Insert Into matches
(player_id,game_id,match_date,score,duration_min,result,mode)
Values
(1,1,'2024-04-10 14:00:00',2500,40,'Win','Solo'),
(2,2,'2024-04-11 15:00:00',1800,35,'Loss','Team'),
(3,3,'2024-04-12 16:00:00',3200,60,'Win','Squad'),
(4,4,'2024-04-13 17:00:00',2100,45,'Draw','Duo'),
(5,5,'2024-04-14 18:00:00',1500,30,'Loss','Solo')


--14. Insert a tournament record for game_id = 1 with a prize pool of 100000, status 'Ongoing', and winner_id as NULL

Insert Into tournaments
(tournament_name,game_id,start_date,end_date,prize_pool,winner_id,status)
Values
('Gaming Championship',1,'2024-05-01','2024-05-15',100000,NULL,'ongoing')


--15. Update the level of player_id = 5 to 25 and increase their coins by 500

Update players
Set level = 25,
coins = coins + 500
Where player_id = 5


--16. Update the status of all players who registered before '2023-01-01' and have level less than 5 to 'Inactive'

Update players
Set status = 'Inactive'
Where registration_date < '2023-01-01'
And level < 5


--17. Increase the price of all games in the 'RPG' genre by 10%

Update games
Set price = price * 1.10
Where genre = 'RPG'


--18. Update the winner_id of tournament_id = 3 to player_id = 10 and change its status to 'Completed'

Update tournaments
Set winner_id = 10,
status = 'completed'
Where tournament_id = 3


--19. Delete all matches where result = 'Loss' and score < 100

Delete From matches
Where result = 'Loss'
And score < 100


--20. Delete all achievements earned more than 2 years ago

Delete From achievements
Where earned_date < DateAdd(Year,-2,GetDate())



--21. Select all columns from the players table

Select *
From players


--22. Retrieve only the username, email, and country of all players

Select username, email, country
From players


--23. Find all players whose country is 'India'

Select *
From players
Where country = 'India'


--24. List all games with a rating greater than or equal to 4.0

Select *
From games
Where rating >= 4.0


--25. Display all matches where the result was 'Win'

Select *
From matches
Where result = 'Win'


--26. Find all players whose level is between 10 and 50 inclusive

Select *
From players
Where level Between 10 And 50


--27. Retrieve all games where the price is greater than 500

Select *
From games
Where price > 500


--28. List all tournaments with status 'Completed'

Select *
From tournaments
Where status = 'completed'


--29. Find all players whose username starts with 'Pro'

Select *
From players
Where username Like 'Pro%'


--30. Display all games where the genre is either 'Action' or 'Strategy'

Select *
From games
Where genre In('Action','Strategy')


--31. Retrieve all purchases made using the payment method 'UPI' or 'Card'

Select *
From purchases
Where payment_method In('UPI','Card')


--32. Find all achievements with rarity 'Legendary'

Select *
From achievements
Where rarity = 'Legendary'


--33. List all players whose email ends with '@gmail.com'

Select *
From players
Where email Like '%@gmail.com'


--34. Display DISTINCT countries from the players table

Select Distinct country
From players


--35. Find all matches where the mode is NOT 'Solo'. Use the NOT operator

Select *
From matches
Where Not mode = 'Solo'


--36. List all players ordered by their level in descending order

Select *
From players
Order By level Desc


--37. Display all games ordered by rating in descending order, and then by price in ascending order

Select *
From games
Order By rating Desc, price Asc


--38. Retrieve all matches ordered by score in descending order. Show only the top 10 records

Select Top 10 *
From matches
Order By score Desc


--39. List all tournaments ordered by prize_pool in descending order

Select *
From tournaments
Order By prize_pool Desc


--40. Display all purchases ordered by purchase_date in descending order

Select *
From purchases
Order By purchase_date Desc


--41. List all matches along with the player username and game name. Display username, game_name, score, result, and match_date
-- INNER JOIN

Select p.username,
g.game_name,
m.score,
m.result,
m.match_date
From matches m
Inner Join players p
On m.player_id = p.player_id
Inner Join games g
On m.game_id = g.game_id


--42. Display all achievements with the player username and game name. Show username, game_name, achievement_name, rarity, and earned_date
-- INNER JOIN

Select p.username,
g.game_name,
a.achievement_name,
a.rarity,
a.earned_date
From achievements a
Inner Join players p
On a.player_id = p.player_id
Inner Join games g
On a.game_id = g.game_id


--43. List all purchases with player username, game name, item name, and amount
-- INNER JOIN

Select p.username,
g.game_name,
pu.item_name,
pu.amount,
pu.purchase_date
From purchases pu
Inner Join players p
On pu.player_id = p.player_id
Inner Join games g
On pu.game_id = g.game_id


--44. Show all tournaments along with the game name and winner username
-- INNER JOIN

Select t.tournament_name,
g.game_name,
p.username,
t.prize_pool,
t.status
From tournaments t
Inner Join games g
On t.game_id = g.game_id
Inner Join players p
On t.winner_id = p.player_id


--45. Find all matches where players achieved a score greater than 1000
-- INNER JOIN

Select p.username,
g.game_name,
m.score,
m.match_date
From matches m
Inner Join players p
On m.player_id = p.player_id
Inner Join games g
On m.game_id = g.game_id
Where m.score > 1000


--46. Find all players who have NEVER played any match. Display username and email
-- LEFT JOIN

Select p.username,
p.email
From players p
Left Join matches m
On p.player_id = m.player_id
Where m.match_id Is Null


--47. List all games along with the count of matches played for each game, including games with zero matches
-- LEFT JOIN

Select g.game_name,
Count(m.match_id) As match_count
From games g
Left Join matches m
On g.game_id = m.game_id
Group By g.game_name


--48. Find all players who have NOT earned any achievement. Display username and country
-- LEFT JOIN

Select p.username,
p.country
From players p
Left Join achievements a
On p.player_id = a.player_id
Where a.achievement_id Is Null


--49. Display all games along with the total purchase revenue for each game, including games with no purchases
-- LEFT JOIN

Select g.game_name,
IsNull(Sum(p.amount),0) As total_revenue
From games g
Left Join purchases p
On g.game_id = p.game_id
Group By g.game_name


--50. List all tournaments along with the winner username. Include tournaments that do not have a winner yet
-- LEFT JOIN

Select t.tournament_name,
p.username As winner_username,
t.prize_pool,
t.status
From tournaments t
Left Join players p
On t.winner_id = p.player_id


--51. Write a query joining players, matches, and games to display player username, game name, score, result, duration_min, and match_date
-- INNER JOIN

Select p.username,
g.game_name,
m.score,
m.result,
m.duration_min,
m.match_date
From matches m
Inner Join players p
On m.player_id = p.player_id
Inner Join games g
On m.game_id = g.game_id


--52. Generate a complete tournament report: tournament name, game name, winner username, winner country, prize pool, start date, and end date
-- INNER JOIN

Select t.tournament_name,
g.game_name,
p.username As winner_username,
p.country As winner_country,
t.prize_pool,
t.start_date,
t.end_date
From tournaments t
Inner Join games g
On t.game_id = g.game_id
Left Join players p
On t.winner_id = p.player_id


--53. Show a comprehensive purchase report: player username, player country, game name, item name, amount, payment method, and purchase date
-- INNER JOIN

Select p.username,
p.country,
g.game_name,
pu.item_name,
pu.amount,
pu.payment_method,
pu.purchase_date
From purchases pu
Inner Join players p
On pu.player_id = p.player_id
Inner Join games g
On pu.game_id = g.game_id


--54. Find all players from 'India' who have won matches in 'Action' games
-- INNER JOIN

Select p.username,
g.game_name,
m.score,
m.match_date
From players p
Inner Join matches m
On p.player_id = m.player_id
Inner Join games g
On m.game_id = g.game_id
Where p.country = 'India'
And m.result = 'Win'
And g.genre = 'Action'


--55. List all achievements earned in games with a rating above 4.0
-- INNER JOIN

Select p.username,
g.game_name,
a.achievement_name,
a.rarity,
g.rating
From achievements a
Inner Join players p
On a.player_id = p.player_id
Inner Join games g
On a.game_id = g.game_id
Where g.rating > 4.0


--56. Find pairs of players who are from the same country
-- SELF JOIN

Select p1.username As player1_username,
p2.username As player2_username,
p1.country
From players p1
Inner Join players p2
On p1.country = p2.country
And p1.player_id < p2.player_id


--57. Find pairs of games that were released in the same year
-- SELF JOIN

Select g1.game_name As game1_name,
g2.game_name As game2_name,
Year(g1.release_date) As release_year
From games g1
Inner Join games g2
On Year(g1.release_date) = Year(g2.release_date)
And g1.game_id < g2.game_id


--58. Write a FULL OUTER JOIN between players and matches to show all players and all matches
-- FULL OUTER JOIN

Select p.player_id,
p.username,
m.match_id,
m.game_id,
m.score,
m.result
From players p
Full Outer Join matches m
On p.player_id = m.player_id


--59. Write a CROSS JOIN between games and match modes using Solo, Duo, Squad, Team
-- CROSS JOIN

Select g.game_name,
m.mode
From games g
Cross Join
(
Select 'Solo' As mode
Union All
Select 'Duo'
Union All
Select 'Squad'
Union All
Select 'Team'
) m


--60. Perform a CROSS JOIN between players and games to list all possible player-game combinations. Limit the result to 20 rows
-- CROSS JOIN

Select Top 20
p.username,
g.game_name
From players p
Cross Join games g


--61. Find the total number of registered players on the platform. Use COUNT

Select Count(*) As total_players
From players


--62. Calculate the highest score, lowest score, and average score across all matches

Select Max(score) As highest_score,
Min(score) As lowest_score,
Avg(score) As average_score
From matches


--63. Find the total revenue generated from all purchases. Use SUM on the amount column

Select Sum(amount) As total_revenue
From purchases


--64. Calculate the average prize pool across all completed tournaments

Select Avg(prize_pool) As average_prize_pool
From tournaments
Where status = 'completed'


--65. Count the total number of achievements earned per rarity level

Select rarity,
Count(*) As achievement_count
From achievements
Group By rarity


--66. Count the total number of matches played by each player. Display username and match_count. Order by match_count descending
-- INNER JOIN

Select p.username,
Count(m.match_id) As match_count
From players p
Inner Join matches m
On p.player_id = m.player_id
Group By p.username
Order By match_count Desc


--67. Find the total revenue generated from purchases for each game. Display game_name and total_revenue. Order by total_revenue descending
-- INNER JOIN

Select g.game_name,
Sum(p.amount) As total_revenue
From games g
Inner Join purchases p
On g.game_id = p.game_id
Group By g.game_name
Order By total_revenue Desc


--68. Group all matches by result and count how many matches ended with each result

Select result,
Count(*) As match_count
From matches
Group By result


--69. Find players who have earned more than 3 achievements. Display username and achievement_count
-- INNER JOIN

Select p.username,
Count(a.achievement_id) As achievement_count
From players p
Inner Join achievements a
On p.player_id = a.player_id
Group By p.username
Having Count(a.achievement_id) > 3


--70. List games that have been played in more than 10 matches. Display game_name and total_matches
-- INNER JOIN

Select g.game_name,
Count(m.match_id) As total_matches
From games g
Inner Join matches m
On g.game_id = m.game_id
Group By g.game_name
Having Count(m.match_id) > 10
Order By total_matches Desc
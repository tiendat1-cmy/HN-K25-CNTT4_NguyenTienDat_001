create database thithulan1;
use thithulan1;

create table Games (
    game_id varchar(5) primary key,
    game_name varchar(100) not null unique,
    genre varchar(50) not null,
    developer varchar(100) not null
);

create table Matches (
    match_id varchar(5) primary key ,
    game_id varchar(5) not null,
    arena_name varchar(50) not null,
    start_time datetime not null,
    entry_fee decimal(10,2) not null,
    foreign key (game_id) references Games(game_id)
);


create table Players (
    player_id varchar(5) primary key,
    nickname varchar(100) not null,
    email varchar(100)not null unique,
    rank_level varchar(50) not null
);

create table Registrations (
    reg_id int auto_increment primary key,
    match_id varchar(5) not null,
    player_id varchar(5) not null,
    team_name varchar(50) not null,
    status varchar(20) not null,
    foreign key (match_id) references Matches(match_id) on delete cascade,
    foreign key (player_id) references Players(player_id),
    unique (match_id, player_id)
);



insert into Games values
('G01', 'League of Legends', 'MOBA', 'Riot'),
('G02', 'Valorant', 'FPS', 'Riot'),
('G03', 'DOTA 2', 'MOBA', 'Valve'),
('G04', 'CS2', 'FPS', 'Valve');


insert into Matches values
('S01', 'G01', 'Stadium A', '2025-11-10 18:00:00', 500000.00),
('S02', 'G02', 'Studio B', '2025-11-10 20:00:00', 300000.00),
('S03', 'G01', 'Stadium A', '2025-11-11 09:00:00', 200000.00),
('S04', 'G04', 'Online Server', '2025-11-12 14:00:00', 150000.00);


insert into Players values
('P01', 'Faker', 'faker@t1.com', 'Challenger'),
('P02', 'TenZ', 'tenz@sentinels.com', 'Radiant'),
('P03', 'S1mple', 'simple@navi.com', 'Global Elite');


insert into  Registrations values
(1, 'S01', 'P01', 'T1', 'Confirmed'),
(2, 'S02', 'P02', 'Sentinels', 'Confirmed'),
(3, 'S01', 'P03', 'NAVI', 'Canceled'),
(4, 'S04', 'P01', 'T1', 'Confirmed'),
(5, 'S03', 'P02', 'MixTeam', 'Pending');

update Matches
set entry_fee = entry_fee* 1.15
where match_id = 'S01';


update Players
set rank_level = 'Legendary'
where nickname = 'Faker';

delete from Registrations
where status = 'Canceled';

alter table Matches
add constraint chk_entry_fee check (entry_fee >= 0);


alter table Registrations
alter status set default 'Pending';


alter table Players
add nationality varchar(50);


-- truy van co ban 
select * from Games 
where genre = 'MOBA';

select  nickname,email
from Players
where nickname Like '%e%';

select match_id, arena_name, start_time 
from Matches 
order by start_time desc;



select * 
from Matches 
order by entry_fee asc
limit 3;

select game_name, genre
from Games
limit 2 offset 1;

update Matches
set entry_fee = entry_fee * 0.8
where arena_name = 'Online Server';

update Players
set nickname = upper(nickname);

delete from Matches
where entry_fee = 0;

-- truy van nang cao 

select r.reg_id, p.nickname, g.game_name, r.team_name
from Registrations r
join Players p on r.player_id = p.player_id
join Matches m on r.match_id = m.match_id
join Games g on m.game_id = g.game_id
where r.status = 'Confirmed';


select g.game_name, m.start_time
from Games g
left join Matches m on g.game_id = m.game_id;


select status, count(*) as total
from Registrations
group by status;


select p.nickname, count(*) as total_matches
from Registrations r
join Players p on r.player_id = p.player_id
group by p.nickname
having count(*) >= 2;


select *
from Matches
where entry_fee < (
    select avg(entry_fee) from Matches
);


select distinct p.nickname, p.rank_level
from Players p
join Registrations r on p.player_id = r.player_id
join Matches m on r.match_id = m.match_id
join Games g on m.game_id = g.game_id
where g.game_name = 'League of Legends';


select *
from Matches
where month(start_time) = 11
and year(start_time) = 2025;
 











 








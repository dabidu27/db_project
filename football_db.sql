create table Stadiums(

    stadium_id number(3) primary key,
    stadium_name varchar2(25),
    city varchar2(20),
    country varchar2(20),
    construction_year number(4),
    construction_cost number(4),
    annual_maintenance_cost number(4),
    naming_rights_revenue number(4)
);


create table Teams(
    team_name varchar2(30) primary key,
    league varchar2(30),
    market_value number(4),
    debt_amount number(4),
    shirt_sponsor_fee number(4),
    stadium_id number(3) references Stadiums(stadium_id),

    constraint uq_stadium_id UNIQUE(stadium_id)
);

create table Staff(
    staff_id number(4) primary key,
    first_name varchar2(20) NOT NULL,
    last_name varchar2(20) NOT NULL,
    role VARCHAR2 (20) not NULL,
    yearly_salary number(3),
    team_name VARCHAR2(30) references Teams(team_name)
);

create table Players(

    player_id number(4) primary key,
    first_name varchar2(20),
    last_name varchar2(20),
    position varchar2(15),
    team_name varchar2(30),
    academy_player number(1),
    transfer_fee number(3),
    yearly_salary number(3),
    goal_bonus number(3),
    clean_sheet_bonus number(3),
    release_clause number(3),
    contract_start_date date,
    contract_end_date date,

    constraint fk_players foreign key (team_name) references Teams(team_name),
    constraint fname_ck check(first_name is not null),
    constraint lname_ck check(last_name is not null)
);

create table matches(
    match_id number(4) primary key,
    season varchar2(9),
    home_team_name varchar2(30) REFERENCES Teams(team_name),
    away_team_name varchar2(30) REFERENCES Teams(team_name),
    attendence number(5),
    ticket_price number(4),

    constraint ck_home_team check(home_team_name is not null),
    constraint ck_away_team check(away_team_name is not null),
    CONSTRAINT ck_diff_teams CHECK (home_team_name != away_team_name)
);

create table Players_Matches_Performance(
    match_id number(4) references Matches(match_id),
    player_id number(4) references Players(player_id),
    goals_scored number(1),
    clean_sheet number(1),

    constraint pk_players_matches_performance PRIMARY KEY(match_id, player_id)
);
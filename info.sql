
create database univercity;
\ c univercity;

create table talabalar (
    id uuid primary key default gen_random_uuid(),
    fio varchar(300) not null,
    yashash_joy varchar(300) not null,
    birth_date date not null,
    gpa int not null
);

create table kurslar (
    id uuid primary key default gen_random_uuid(),
    talaba_id uuid  not null,
    kurs_nomi varchar(100)not null,
    gpa int not null
);


create index idx_talaba_id on talabalar(id);

select * from talabalar order by gpa desc limit 10;

select * from talabalar limit 10 offset 5;

select yashash_joy ,count as oquvchilar_soni from talabalar group by yashash_joy;

select talaba_id from kurslar where kurs_nomi='komp injiniringi' union select talaba_id from kurslar where kurs_nomi='dasturiy injiniringi';

select kurs_nomi, gpa from kurslar group by kurs_nomi having gpa>3;

select * from talabalar where gpa between 2.6 and 5 or yashash_joy = 'ellikqala';

select * from talabalar where fio ilike '%va';
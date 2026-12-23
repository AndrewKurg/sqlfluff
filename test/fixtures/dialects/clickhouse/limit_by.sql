with toto as (SELECT 1 as id, 'test' as name) SELECT * FROM toto LIMIT 1, 2 by id;

with toto as (SELECT 1 as id, 'test' as name) SELECT * FROM toto LIMIT 1 by id;

with toto as (SELECT 1 as id, 'test' as name) SELECT * FROM toto LIMIT 2 OFFSET 1 by id;

with toto as (SELECT 1 as id, 'test' as name) SELECT * FROM toto LIMIT 2, 1 by (id, name);

with toto as (SELECT 1 as id, 'test' as name) SELECT * FROM toto LIMIT 1 by id, name;

with toto as (SELECT 1 as id, 'test' as name) SELECT * FROM toto LIMIT 2 OFFSET 1 by id, name;

select * from (select uid, name, age from system.one array join [1231, 6666, 8888] as uid, ['John', 'Ksenia', 'Alice'] as name, [33, 48, 50] as age) order by age limit 1 by name, cast(age as UInt64);

select * from (select uid, name, age from system.one array join [1231, 6666, 8888] as uid, ['John', 'Ksenia', 'Alice'] as name, [33, 48, 50] as age) order by age limit 1, 2 by (name, cast(age as UInt64));

select * from (select uid, name, age from system.one array join [1231, 6666, 8888] as uid, ['John', 'Ksenia', 'Alice'] as name, [33, 48, 50] as age) order by age limit 1 offset 2 by (name), (cast(age as UInt64));

select * from (select uid, name, age from system.one array join [1231, 6666, 8888] as uid, ['John', 'Ksenia', 'Alice'] as name, [33, 48, 50] as age) order by age limit 1 offset 2 by (1, 2);

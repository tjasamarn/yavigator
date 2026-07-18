-- Exchange dates: when the experience itself runs, separate from the
-- application deadline. Duration is derived in-app from start/end.
alter table opportunities add column if not exists start_date date;
alter table opportunities add column if not exists end_date date;

create index if not exists opportunities_start_date_idx on opportunities (start_date);

update opportunities set start_date = '2026-09-15', end_date = '2027-03-15'
  where location = 'Lisbon, Portugal' and title like 'European Solidarity Corps%';

update opportunities set start_date = '2026-08-10', end_date = '2026-08-17'
  where location = 'Athens, Greece';

update opportunities set start_date = '2026-10-01', end_date = '2026-10-29'
  where location = 'EU-wide' and title like 'DiscoverEU%';

update opportunities set start_date = '2026-09-01', end_date = '2027-02-28'
  where location = 'Krakow, Poland';

update opportunities set start_date = '2026-09-10', end_date = '2026-09-14'
  where location = 'Riga, Latvia';

update opportunities set start_date = '2026-08-31', end_date = '2026-09-30'
  where location = 'EU-wide' and title like 'InterRail%';

update opportunities set start_date = '2026-08-15', end_date = '2026-12-14'
  where location = 'Berlin, Germany';

update opportunities set start_date = '2026-09-25', end_date = '2026-10-02'
  where location = 'Zagreb, Croatia';

update opportunities set start_date = '2026-08-22', end_date = '2026-08-24'
  where location = 'Paris, France';

update opportunities set start_date = '2026-08-10', end_date = '2026-11-09'
  where location = 'Split, Croatia';

update opportunities set start_date = '2026-10-15', end_date = '2026-10-18'
  where location = 'Copenhagen, Denmark';

update opportunities set start_date = '2026-10-01', end_date = '2026-10-08'
  where location = 'Toulouse, France';

update opportunities set start_date = '2026-08-25', end_date = '2026-09-24'
  where location = 'EU-wide' and title like 'FlixBus%';

update opportunities set start_date = '2026-09-05', end_date = '2027-03-04'
  where location = 'Thessaloniki, Greece';

update opportunities set start_date = '2026-10-10', end_date = '2026-10-17'
  where location = 'Dublin, Ireland';

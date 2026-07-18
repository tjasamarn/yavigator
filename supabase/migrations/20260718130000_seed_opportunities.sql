-- Seed data for the hackathon demo. Realistic but hand-written, not scraped.

insert into opportunities (title, description, url, source, location, deadline, tags, raw_text) values
(
  'European Solidarity Corps: Youth Worker in Lisbon',
  'Join a 6-month volunteering placement supporting a youth center in Lisbon. Travel, accommodation, food and a monthly allowance are fully covered by the EU. No experience required, ages 18-30.',
  'https://europa.eu/youth/solidarity/placement/lisbon-youth-center_en',
  'web:europa.eu',
  'Lisbon, Portugal',
  '2026-09-15',
  array['volunteering','fully-funded','esc','long-term'],
  'ESC placement, Lisbon youth center, 6 months, all costs covered'
),
(
  'Erasmus+ Youth Exchange: Climate Action in Athens',
  'One-week youth exchange bringing together 30 participants from 5 countries to design local climate campaigns. Flights, food and accommodation covered under Erasmus+ mobility grants.',
  'https://erasmusplus.ec.europa.eu/exchanges/climate-athens',
  'telegram:erasmusplus',
  'Athens, Greece',
  '2026-08-01',
  array['youth-exchange','fully-funded','erasmus','short-term','climate'],
  'Youth exchange, Athens, climate action, 1 week, Erasmus+ grant'
),
(
  'DiscoverEU: Free Interrail Pass for 18-Year-Olds',
  'EU initiative giving free rail passes to thousands of 18-year-olds to travel across Europe for up to a month. Applications open twice a year, purely competitive selection, no essay required.',
  'https://youth.europa.eu/discovereu_en',
  'web:youth.europa.eu',
  'EU-wide',
  '2026-10-01',
  array['travel-pass','fully-funded','under-30','flexible-dates'],
  'DiscoverEU rail pass, 18 year olds, free travel across EU'
),
(
  'European Voluntary Service: Animal Shelter in Krakow',
  'Long-term volunteering role at an animal rescue shelter outside Krakow. Housing on-site, monthly stipend, Polish language classes included.',
  'https://volunteer.pl/krakow-shelter-esc',
  'web:volunteer.pl',
  'Krakow, Poland',
  '2026-08-20',
  array['volunteering','fully-funded','esc','long-term','animals'],
  'Animal shelter volunteering Krakow, ESC, housing + stipend'
),
(
  'Erasmus+ Training Course: Digital Skills for NGOs',
  'Free 5-day training course in Riga for young people working or volunteering at NGOs, focused on digital tools and social media campaigning. Travel reimbursed up to 275 EUR.',
  'https://t.me/erasmusplus/4821',
  'telegram:erasmusplus',
  'Riga, Latvia',
  '2026-09-05',
  array['training','fully-funded','erasmus','short-term','digital-skills'],
  'Training course, Riga, digital skills for NGOs, travel reimbursed'
),
(
  'InterRail Youth Discount: 25% Off Global Pass',
  'Limited-time discount on InterRail Global Passes for travelers under 28. Stackable with student ID discounts at participating railways.',
  'https://interrail.eu/en/promotions/youth-2026',
  'web:interrail.eu',
  'EU-wide',
  '2026-08-31',
  array['travel-pass','discount','under-30'],
  'InterRail youth discount, 25% off global pass, under 28'
),
(
  'ESC Volunteering: Community Garden Project in Berlin',
  'Help run an urban community garden and food-sharing initiative in Berlin. 4-month placement, accommodation in shared flat covered, weekly stipend for food.',
  'https://esc-berlin-garden.de/apply',
  'web:esc-berlin-garden.de',
  'Berlin, Germany',
  '2026-08-10',
  array['volunteering','fully-funded','esc','medium-term','environment'],
  'Community garden Berlin, ESC, 4 months, accommodation covered'
),
(
  'Erasmus+ Youth Exchange: Media Literacy in Zagreb',
  'Workshop-based exchange teaching participants to spot misinformation and create fact-checked content. 8 days, participants from Slovenia, Croatia, Italy, Austria and Hungary.',
  'https://t.me/eurodesk/2210',
  'telegram:eurodesk',
  'Zagreb, Croatia',
  '2026-09-22',
  array['youth-exchange','fully-funded','erasmus','short-term','media'],
  'Media literacy exchange, Zagreb, 8 days, 5 countries'
),
(
  'Free Museum Pass Weekend for Students (Paris)',
  'All Paris municipal museums free for EU students under 26 for one weekend, part of a youth culture access initiative.',
  'https://paris.fr/jeunesse/musees-gratuits-2026',
  'web:paris.fr',
  'Paris, France',
  '2026-08-16',
  array['culture','discount','under-30','weekend'],
  'Free museum weekend Paris, students under 26'
),
(
  'European Solidarity Corps: Coastal Cleanup Coordinator in Split',
  'Coordinate weekly beach and coastal cleanup volunteer groups over the summer season. 3-month placement, seaside accommodation provided.',
  'https://esc.hr/split-coastal-cleanup',
  'web:esc.hr',
  'Split, Croatia',
  '2026-08-05',
  array['volunteering','fully-funded','esc','medium-term','environment'],
  'Coastal cleanup Split, ESC, 3 months, seaside accommodation'
),
(
  'Erasmus+ Study Visit: Renewable Energy in Copenhagen',
  'Free 4-day study visit to Danish renewable energy facilities for students in environmental or engineering programs. Grant covers flights and hostel.',
  'https://erasmusplus.ec.europa.eu/study-visits/copenhagen-energy',
  'web:erasmusplus.ec.europa.eu',
  'Copenhagen, Denmark',
  '2026-10-12',
  array['study-visit','fully-funded','erasmus','short-term','energy'],
  'Study visit Copenhagen, renewable energy, flights + hostel covered'
),
(
  'Youth Exchange: Circus Arts and Inclusion in Toulouse',
  'Creative exchange combining circus skills training with inclusion workshops for young people with and without disabilities. Fully accessible venue, travel and food covered.',
  'https://t.me/eurodesk/2255',
  'telegram:eurodesk',
  'Toulouse, France',
  '2026-09-30',
  array['youth-exchange','fully-funded','erasmus','short-term','inclusion'],
  'Circus arts exchange Toulouse, inclusion focus, travel covered'
),
(
  'FlixBus Youth Card: Unlimited EU Routes for a Month',
  'Promotional monthly pass for travelers under 27 covering unlimited FlixBus routes across 30 European countries.',
  'https://flixbus.com/youthcard-2026',
  'web:flixbus.com',
  'EU-wide',
  '2026-08-25',
  array['travel-pass','discount','under-30','flexible-dates'],
  'FlixBus youth card, unlimited routes, under 27, one month'
),
(
  'ESC Volunteering: Refugee Support Center in Thessaloniki',
  'Support language classes and integration activities at a refugee support center. 6-month placement, monthly allowance, Greek and English speaking staff on site.',
  'https://esc-greece.org/thessaloniki-refugee-support',
  'web:esc-greece.org',
  'Thessaloniki, Greece',
  '2026-09-01',
  array['volunteering','fully-funded','esc','long-term','social'],
  'Refugee support center Thessaloniki, ESC, 6 months'
),
(
  'Erasmus+ Youth Exchange: Mental Health Awareness in Dublin',
  'Peer-led workshops on youth mental health, stress management and support networks. 7-day exchange, travel and full board covered under Erasmus+.',
  'https://t.me/erasmusplus/4903',
  'telegram:erasmusplus',
  'Dublin, Ireland',
  '2026-10-05',
  array['youth-exchange','fully-funded','erasmus','short-term','health'],
  'Mental health exchange Dublin, 7 days, Erasmus+ funded'
);

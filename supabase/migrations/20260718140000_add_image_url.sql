alter table opportunities add column if not exists image_url text;

update opportunities set image_url = 'https://upload.wikimedia.org/wikipedia/commons/thumb/f/f2/Lisboa_-_Portugal_%2852597836992%29.jpg/1280px-Lisboa_-_Portugal_%2852597836992%29.jpg'
  where location = 'Lisbon, Portugal';

update opportunities set image_url = 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/74/Monastiraki_Square_and_Acropolis_in_Athens_%2844149181684%29.jpg/1280px-Monastiraki_Square_and_Acropolis_in_Athens_%2844149181684%29.jpg'
  where location = 'Athens, Greece';

update opportunities set image_url = 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a3/Krakow_Rynek_Glowny_panorama_2.jpg/1280px-Krakow_Rynek_Glowny_panorama_2.jpg'
  where location = 'Krakow, Poland';

update opportunities set image_url = 'https://upload.wikimedia.org/wikipedia/commons/thumb/f/f7/Museumsinsel_Berlin_Juli_2021_1_%28cropped%29_b.jpg/1280px-Museumsinsel_Berlin_Juli_2021_1_%28cropped%29_b.jpg'
  where location = 'Berlin, Germany';

update opportunities set image_url = 'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2f/Riga_%2833844464828%29.jpg/1280px-Riga_%2833844464828%29.jpg'
  where location = 'Riga, Latvia';

update opportunities set image_url = 'https://upload.wikimedia.org/wikipedia/commons/thumb/c/cd/Zagreb_%2829255640143%29.jpg/1280px-Zagreb_%2829255640143%29.jpg'
  where location = 'Zagreb, Croatia';

update opportunities set image_url = 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4b/La_Tour_Eiffel_vue_de_la_Tour_Saint-Jacques%2C_Paris_ao%C3%BBt_2014_%282%29.jpg/1280px-La_Tour_Eiffel_vue_de_la_Tour_Saint-Jacques%2C_Paris_ao%C3%BBt_2014_%282%29.jpg'
  where location = 'Paris, France';

update opportunities set image_url = 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/ab/Split_080620-133710-IMG_0968x.jpg/1280px-Split_080620-133710-IMG_0968x.jpg'
  where location = 'Split, Croatia';

update opportunities set image_url = 'https://upload.wikimedia.org/wikipedia/commons/thumb/1/15/2018_-_Christiansborg_from_the_Marble_Bridge.jpg/1280px-2018_-_Christiansborg_from_the_Marble_Bridge.jpg'
  where location = 'Copenhagen, Denmark';

update opportunities set image_url = 'https://upload.wikimedia.org/wikipedia/commons/thumb/f/f7/Toulouse_-_vue_du_Vieux_Toulouse_depuis_St_Sernin_06.jpg/1280px-Toulouse_-_vue_du_Vieux_Toulouse_depuis_St_Sernin_06.jpg'
  where location = 'Toulouse, France';

update opportunities set image_url = 'https://upload.wikimedia.org/wikipedia/commons/thumb/f/fa/Tessaloniki_BW_2017-10-05_18-22-47.jpg/1280px-Tessaloniki_BW_2017-10-05_18-22-47.jpg'
  where location = 'Thessaloniki, Greece';

update opportunities set image_url = 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/92/Dublin_-_aerial_-_2025-07-07_01.jpg/1280px-Dublin_-_aerial_-_2025-07-07_01.jpg'
  where location = 'Dublin, Ireland';

update opportunities set image_url = 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/99/SNCF_TGV_Duplex_2N2_4718_%288464339495%29.jpg/1280px-SNCF_TGV_Duplex_2N2_4718_%288464339495%29.jpg'
  where location = 'EU-wide';

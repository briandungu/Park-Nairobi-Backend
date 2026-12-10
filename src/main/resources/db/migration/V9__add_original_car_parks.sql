-- Car parks and bays from the original local database (before hosting).
-- Safe to run on a database that already has some of them: nothing is replaced or deleted.

INSERT INTO parking_areas (name, address, latitude, longitude, total_slots)
SELECT 'Nairobi CBD Parking', 'Kimathi Street, Nairobi CBD', -1.2864000, 36.8172000, 5 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM parking_areas WHERE name = 'Nairobi CBD Parking');
INSERT INTO parking_areas (name, address, latitude, longitude, total_slots)
SELECT 'Westlands Parking', 'Westlands Road, Westlands', -1.2673000, 36.8094000, 3 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM parking_areas WHERE name = 'Westlands Parking');
INSERT INTO parking_areas (name, address, latitude, longitude, total_slots)
SELECT 'Upper Hill Parking', 'Upper Hill Road, Upper Hill', -1.2967000, 36.8219000, 2 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM parking_areas WHERE name = 'Upper Hill Parking');
INSERT INTO parking_areas (name, address, latitude, longitude, total_slots)
SELECT 'Mombasa CBD Parking', 'Moi Avenue, Mombasa CBD', -4.0435000, 39.6682000, 5 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM parking_areas WHERE name = 'Mombasa CBD Parking');
INSERT INTO parking_areas (name, address, latitude, longitude, total_slots)
SELECT 'Nakuru Town Parking', 'Kenyatta Avenue, Nakuru Town', -0.3031000, 36.0800000, 4 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM parking_areas WHERE name = 'Nakuru Town Parking');
INSERT INTO parking_areas (name, address, latitude, longitude, total_slots)
SELECT 'Kisumu CBD Parking', 'Oginga Odinga Street, Kisumu', -0.0917000, 34.7680000, 4 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM parking_areas WHERE name = 'Kisumu CBD Parking');
INSERT INTO parking_areas (name, address, latitude, longitude, total_slots)
SELECT 'Eldoret Town Parking', 'Uganda Road, Eldoret', 0.5143000, 35.2698000, 3 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM parking_areas WHERE name = 'Eldoret Town Parking');
INSERT INTO parking_areas (name, address, latitude, longitude, total_slots)
SELECT 'Thika Road Parking', 'Thika Road, Nairobi', -1.2190000, 36.8879000, 3 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM parking_areas WHERE name = 'Thika Road Parking');
INSERT INTO parking_areas (name, address, latitude, longitude, total_slots)
SELECT 'Karen Parking', 'Karen Road, Karen, Nairobi', -1.3190000, 36.7130000, 3 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM parking_areas WHERE name = 'Karen Parking');
INSERT INTO parking_areas (name, address, latitude, longitude, total_slots)
SELECT 'Nyali Mombasa Parking', 'Nyali Road, Nyali, Mombasa', -4.0200000, 39.7100000, 3 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM parking_areas WHERE name = 'Nyali Mombasa Parking');
INSERT INTO parking_areas (name, address, latitude, longitude, total_slots)
SELECT 'Chuka Town Parking', 'Chuka Town Centre, Tharaka-Nithi', -0.3390000, 37.6490000, 3 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM parking_areas WHERE name = 'Chuka Town Parking');
INSERT INTO parking_areas (name, address, latitude, longitude, total_slots)
SELECT 'Meru CBD Parking', 'Moi Avenue, Meru Town', 0.0467000, 37.6490000, 4 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM parking_areas WHERE name = 'Meru CBD Parking');
INSERT INTO parking_areas (name, address, latitude, longitude, total_slots)
SELECT 'Embu CBD Parking', 'Kenyatta Highway, Embu Town', -0.5300000, 37.4500000, 4 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM parking_areas WHERE name = 'Embu CBD Parking');
INSERT INTO parking_areas (name, address, latitude, longitude, total_slots)
SELECT 'Chuka University Parking', 'Chuka University, Ndagani, Tharaka-Nithi', -0.3210000, 37.6545800, 5 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM parking_areas WHERE name = 'Chuka University Parking');
INSERT INTO parking_areas (name, address, latitude, longitude, total_slots)
SELECT 'Ndagani Market Parking', 'Ndagani Market, Tharaka-Nithi', -0.3200700, 37.6586400, 5 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM parking_areas WHERE name = 'Ndagani Market Parking');

INSERT IGNORE INTO slots (slot_id, label, parking_area_name, status, latitude, longitude, floor) VALUES
('CHK_A-01', 'Chuka – Bay 01', 'Chuka Town Parking', 'FREE', -0.3390000, 37.6490000, 0),
('CHK_A-02', 'Chuka – Bay 02', 'Chuka Town Parking', 'FREE', -0.3391000, 37.6491000, 0),
('CHK_A-03', 'Chuka – Bay 03', 'Chuka Town Parking', 'FREE', -0.3392000, 37.6492000, 0),
('CUK_A-01', 'Chuka University – Bay 01', 'Chuka University Parking', 'FREE', -0.3209800, 37.6545600, 0),
('CUK_A-02', 'Chuka University – Bay 02', 'Chuka University Parking', 'FREE', -0.3209900, 37.6545700, 0),
('CUK_A-03', 'Chuka University – Bay 03', 'Chuka University Parking', 'FREE', -0.3210000, 37.6545800, 0),
('CUK_A-04', 'Chuka University – Bay 04', 'Chuka University Parking', 'FREE', -0.3210100, 37.6545900, 0),
('CUK_A-05', 'Chuka University – Bay 05', 'Chuka University Parking', 'FREE', -0.3210200, 37.6546000, 0),
('ELD_A-01', 'Eldoret A – Bay 01', 'Eldoret Town Parking', 'FREE', 0.5143000, 35.2698000, 0),
('ELD_A-02', 'Eldoret A – Bay 02', 'Eldoret Town Parking', 'FREE', 0.5144000, 35.2699000, 0),
('ELD_A-03', 'Eldoret A – Bay 03', 'Eldoret Town Parking', 'FREE', 0.5145000, 35.2700000, 0),
('EMB_A-01', 'Embu – Bay 01', 'Embu CBD Parking', 'FREE', -0.5300000, 37.4500000, 0),
('EMB_A-02', 'Embu – Bay 02', 'Embu CBD Parking', 'FREE', -0.5301000, 37.4501000, 0),
('EMB_A-03', 'Embu – Bay 03', 'Embu CBD Parking', 'FREE', -0.5302000, 37.4502000, 0),
('EMB_A-04', 'Embu – Bay 04', 'Embu CBD Parking', 'FREE', -0.5303000, 37.4503000, 0),
('KRN_A-01', 'Karen – Bay 01', 'Karen Parking', 'FREE', -1.3190000, 36.7130000, 0),
('KRN_A-02', 'Karen – Bay 02', 'Karen Parking', 'FREE', -1.3191000, 36.7131000, 0),
('KRN_A-03', 'Karen – Bay 03', 'Karen Parking', 'FREE', -1.3192000, 36.7132000, 0),
('KSM_A-01', 'Kisumu A – Bay 01', 'Kisumu CBD Parking', 'FREE', -0.0917000, 34.7680000, 0),
('KSM_A-02', 'Kisumu A – Bay 02', 'Kisumu CBD Parking', 'FREE', -0.0918000, 34.7681000, 0),
('KSM_A-03', 'Kisumu A – Bay 03', 'Kisumu CBD Parking', 'FREE', -0.0919000, 34.7682000, 0),
('KSM_A-04', 'Kisumu A – Bay 04', 'Kisumu CBD Parking', 'FREE', -0.0920000, 34.7683000, 0),
('LOT_A-01', 'Lot A – Bay 01', 'Nairobi CBD Parking', 'FREE', -1.2864000, 36.8172000, 0),
('LOT_A-02', 'Lot A – Bay 02', 'Nairobi CBD Parking', 'FREE', -1.2865000, 36.8173000, 0),
('LOT_A-03', 'Lot A – Bay 03', 'Nairobi CBD Parking', 'FREE', -1.2866000, 36.8174000, 0),
('LOT_A-04', 'Lot A – Bay 04', 'Nairobi CBD Parking', 'FREE', -1.2867000, 36.8175000, 0),
('LOT_A-05', 'Lot A – Bay 05', 'Nairobi CBD Parking', 'FREE', -1.2868000, 36.8176000, 0),
('LOT_B-01', 'Lot B – Bay 01', 'Westlands Parking', 'FREE', -1.2673000, 36.8094000, 1),
('LOT_B-02', 'Lot B – Bay 02', 'Westlands Parking', 'FREE', -1.2674000, 36.8095000, 1),
('LOT_B-03', 'Lot B – Bay 03', 'Westlands Parking', 'FREE', -1.2675000, 36.8096000, 1),
('LOT_C-01', 'Lot C – Bay 01', 'Upper Hill Parking', 'FREE', -1.2967000, 36.8219000, 0),
('LOT_C-02', 'Lot C – Bay 02', 'Upper Hill Parking', 'FREE', -1.2968000, 36.8220000, 0),
('MBA_A-01', 'Mombasa A – Bay 01', 'Mombasa CBD Parking', 'FREE', -4.0435000, 39.6682000, 0),
('MBA_A-02', 'Mombasa A – Bay 02', 'Mombasa CBD Parking', 'FREE', -4.0436000, 39.6683000, 0),
('MBA_A-03', 'Mombasa A – Bay 03', 'Mombasa CBD Parking', 'FREE', -4.0437000, 39.6684000, 0),
('MBA_A-04', 'Mombasa A – Bay 04', 'Mombasa CBD Parking', 'FREE', -4.0438000, 39.6685000, 0),
('MBA_A-05', 'Mombasa A – Bay 05', 'Mombasa CBD Parking', 'FREE', -4.0439000, 39.6686000, 0),
('MRU_A-01', 'Meru – Bay 01', 'Meru CBD Parking', 'FREE', 0.0467000, 37.6490000, 0),
('MRU_A-02', 'Meru – Bay 02', 'Meru CBD Parking', 'FREE', 0.0468000, 37.6491000, 0),
('MRU_A-03', 'Meru – Bay 03', 'Meru CBD Parking', 'FREE', 0.0469000, 37.6492000, 0),
('MRU_A-04', 'Meru – Bay 04', 'Meru CBD Parking', 'FREE', 0.0470000, 37.6493000, 0),
('NDG_A-01', 'Ndagani Market – Bay 01', 'Ndagani Market Parking', 'FREE', -0.3200499, 37.6586181, 0),
('NDG_A-02', 'Ndagani Market – Bay 02', 'Ndagani Market Parking', 'FREE', -0.3200599, 37.6586281, 0),
('NDG_A-03', 'Ndagani Market – Bay 03', 'Ndagani Market Parking', 'FREE', -0.3200699, 37.6586381, 0),
('NDG_A-04', 'Ndagani Market – Bay 04', 'Ndagani Market Parking', 'FREE', -0.3200799, 37.6586481, 0),
('NDG_A-05', 'Ndagani Market – Bay 05', 'Ndagani Market Parking', 'FREE', -0.3200899, 37.6586581, 0),
('NKR_A-01', 'Nakuru A – Bay 01', 'Nakuru Town Parking', 'FREE', -0.3031000, 36.0800000, 0),
('NKR_A-02', 'Nakuru A – Bay 02', 'Nakuru Town Parking', 'FREE', -0.3032000, 36.0801000, 0),
('NKR_A-03', 'Nakuru A – Bay 03', 'Nakuru Town Parking', 'FREE', -0.3033000, 36.0802000, 0),
('NKR_A-04', 'Nakuru A – Bay 04', 'Nakuru Town Parking', 'FREE', -0.3034000, 36.0803000, 0),
('NYL_A-01', 'Nyali – Bay 01', 'Nyali Mombasa Parking', 'FREE', -4.0200000, 39.7100000, 0),
('NYL_A-02', 'Nyali – Bay 02', 'Nyali Mombasa Parking', 'FREE', -4.0201000, 39.7101000, 0),
('NYL_A-03', 'Nyali – Bay 03', 'Nyali Mombasa Parking', 'FREE', -4.0202000, 39.7102000, 0),
('THK_A-01', 'Thika Rd – Bay 01', 'Thika Road Parking', 'FREE', -1.2190000, 36.8879000, 0),
('THK_A-02', 'Thika Rd – Bay 02', 'Thika Road Parking', 'FREE', -1.2191000, 36.8880000, 0),
('THK_A-03', 'Thika Rd – Bay 03', 'Thika Road Parking', 'FREE', -1.2192000, 36.8881000, 0);

UPDATE slots s JOIN parking_areas a ON a.name = s.parking_area_name
SET s.parking_area_id = a.id
WHERE s.parking_area_id IS NULL;

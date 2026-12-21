
-- 1 Afficher tous les équipements installés dans un lieu donné.

select * 
From Devices 
JOIN Locations 
ON Locations.id=LocationId 
WHERE Locations.Name='agora';

-- 2  Afficher tous les capteurs associés à un équipement spécifique.

SELECT * 
FROM Sensors 
JOIN Devices 
ON Serial=DeviceId 
WHERE Devices.Name= 'IOT-TEMP-HUM-01';

-- 3 Afficher tous les équipements appartenant à un groupe donné.

SELECT * 
FROM Devices 
JOIN Devices_Groupes 
ON Serial = DeviceSerial  
JOIN Groupes  
ON GroupeId = Groupes.Id 
WHERE Groupes.Name = 'Surveillance de la temprature';

--  4 Identifier les équipements appartenant à plusieurs groupes.

SELECT d.Serial, d.Name, COUNT(dg.GroupeId) AS NbGroupes 
FROM Devices d JOIN Devices_Groupes dg 
ON dg.DeviceSerial = d.Serial 
GROUP BY d.Serial, d.Name 
HAVING COUNT(dg.GroupeId) > 1;

-- 5 Calculer la moyenne des mesures enregistrées pour chaque capteur.

SELECT s.Id, s.Name, AVG(m.Value) AS Moyenne 
FROM Sensors s 
LEFT JOIN Measurements m 
ON m.SensorId = s.Id 
GROUP BY s.Id, s.Name;

-- 6 Identifier le capteur ayant enregistré la valeur de mesure la plus élevée.

SELECT s.Id, s.Name, m.Value, m.Date
FROM Measurements m
JOIN Sensors s ON s.Id = m.SensorId
WHERE m.Value = (SELECT MAX(Value) FROM Measurements);
-- 7 Compter le nombre d'équipements installés dans chaque lieu.

SELECT l.Id, l.Name, COUNT(d.Serial) AS NbEquipements
FROM Locations l
LEFT JOIN Devices d ON d.LocationId = l.Id
GROUP BY l.Id, l.Name;




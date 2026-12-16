SELECT COUNT(ips_colleges.ips) as nb
FROM etablissements
LEFT JOIN ips_colleges ON etablissements.uai = ips_colleges.uai


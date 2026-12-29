function ang=jiaj(a,b)

ang=acos(dot(a/sqrt(sum(a.^2)),b/sqrt(sum(b.^2))));
ang=ang/pi*180;
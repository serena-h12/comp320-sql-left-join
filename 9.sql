select track.name
from track
left join playlisttrack
on track.trackid = playlisttrack.trackid
where playlisttrack.trackid is null;
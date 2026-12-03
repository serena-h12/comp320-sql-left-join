select playlist.playlistid, playlist.name
from playlist
join playlisttrack 
on playlist.playlistid = playlisttrack.playlistid
left join track
on playlisttrack.trackid = track.trackid
where track.trackid is null;
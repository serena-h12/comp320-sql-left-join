select c.firstname, c.lastname, (select genre.name
from customer c2 left join invoice
on c2.customerid = invoice.customerid
left join invoiceline 
on invoice.invoiceid = invoiceline.invoiceid
left join track 
on invoiceline.trackid = track.trackid
left join genre
on track.genreid = genre.genreid
where c2.customerid = c.customerid
group by c2.customerid, genre.name
order by c2.customerid, c2.firstname, c2.lastname, COUNT(*) DESC LIMIT 1) as "favorite"
from customer c left join invoice
on c.customerid = invoice.customerid
left join invoiceline 
on invoice.invoiceid = invoiceline.invoiceid
left join track 
on invoiceline.trackid = track.trackid
left join genre
on track.genreid = genre.genreid
group by c.firstname, c.lastname;
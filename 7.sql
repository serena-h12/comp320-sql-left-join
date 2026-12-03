select customer.firstname, customer.lastname, genre.name
from customer left join invoice
on customer.customerid = invoice.customerid
left join invoiceline 
on invoice.invoiceid = invoiceline.invoiceid
left join track 
on invoiceline.trackid = track.trackid
left join genre
on track.genreid = genre.genreid
group by trackid
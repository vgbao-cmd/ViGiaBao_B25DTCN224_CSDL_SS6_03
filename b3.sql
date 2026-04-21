/*
	Logic: dùng COUNT(*) để đếm số lượng bản ghi đơn đặt phòng cho tất cả trạng thái
    Dùng SUM để đếm số lượng bản ghi đơn đặt phòng ở trạng thái status = 'CANCELLED'
    Tính toán SUM bằng CASE WHEN
*/

select used_id, 
	   COUNT(*) as 'total',
       SUM(
			case
				when status = 'CANCELLED' then 1
                else 0
			end
		) as 'cancelled_room'
from Bookings
group by used_id
having total >= 10
	  and cancelled_room > 5
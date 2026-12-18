---
title: Thông báo
description: Sử dụng thông báo và các điều khiển không làm phiền.
---

`argvus-notifications` cung cấp lệnh thông báo và cấu hình Dunst. Giao diện công khai của nó bao gồm:

```sh
argvus notifications status
argvus notifications dnd status
argvus notifications dnd on
argvus notifications dnd off
argvus notifications dnd toggle
argvus notifications corners RADIUS
```

`argvus notifications corners RADIUS` đặt bán kính bo góc của thẻ thông báo, tính bằng pixel. Cài đặt bố cục dùng giá trị này để áp dụng bán kính; người dùng thay đổi qua Trung tâm điều khiển.

Lịch sử vẫn hiển thị khi bật Không làm phiền. Thông báo được nhóm theo ứng dụng, ban đầu thu gọn với bản xem trước mới nhất. Mở nhóm rồi chọn tiêu đề để đọc toàn bộ nội dung. Có thể xóa một nhóm hoặc toàn bộ lịch sử. Cập nhật giữ nguyên các nhóm đang mở. Việc tải lại giao diện vẫn được hoãn khi bật Không làm phiền.

Cửa sổ thông báo là thẻ rộng 280–380 px, chiều cao linh hoạt tối đa 160 px; hai thông báo có thể xuất hiện cùng chỉ báo số thông báo còn lại. Mỗi thẻ hiển thị biểu tượng 48 px, tên ứng dụng bằng màu nhấn của giao diện, tiêu đề in đậm và nội dung tin nhắn. Thanh tiến trình xuất hiện khi người gửi cung cấp giá trị. Người gửi không cung cấp tên ứng dụng (báo cáo là "notify-send") sẽ không hiển thị dòng tên. Thông báo nghiêm trọng dùng nền nghiêm trọng của giao diện và viền nổi bật hơn.

Góc thẻ theo góc cửa sổ: vuông ở chế độ Sticky, và bo tròn với cùng bán kính khi Rounded được bật trong cài đặt viền của Trung tâm điều khiển (Spaced bật mặc định). Nền thẻ mờ khi hiệu ứng trong suốt được bật, và đặc khi tắt.

Thẻ hiển thị biểu tượng hoặc hình ảnh do ứng dụng gửi. Khi một ứng dụng đã biết (trình duyệt, Discord, Spotify, Telegram, Slack, Steam và các ứng dụng khác, được định nghĩa bởi các quy tắc `[argvus-app-*]`) không gửi biểu tượng, biểu tượng của chính ứng dụng đó được dùng; mọi người gửi khác nhận một biểu tượng chung được chọn theo mức độ khẩn cấp. Thông báo do chính ARGVUS gửi hiển thị tên ARGVUS và một biểu tượng ứng với chủ đề của thông báo. Gói cài đặt một chủ đề biểu tượng ẩn `argvus-notifications` để tìm được biểu tượng của các ứng dụng đã đóng gói ngay cả khi đã cài Flatpak, và gói này phụ thuộc vào `papirus-icon-theme`. Các cài đặt hiện có chỉ nhận quy tắc biểu tượng khi đăng nhập hoặc tải lại cấu hình nếu `icon_theme` vẫn còn giá trị gói cũ, hoặc khi bố cục thẻ cũ đang được chuyển đổi; `icon_theme` đã được tùy chỉnh sẽ được giữ nguyên, và khi đó các quy tắc biểu tượng cũng không được thêm.

Để gán biểu tượng dự phòng cho một ứng dụng khác, hãy thêm một quy tắc vào `dunstrc` của riêng bạn tại `$XDG_CONFIG_HOME/argvus/data/dunst/dunstrc`, như ví dụ bên dưới. Trong quy tắc Dunst, `icon` là điều kiện so khớp, không phải biểu tượng được hiển thị; `default_icon` mới là biểu tượng hiển thị.

```ini
[my-app]
    appname = "My App*"
    default_icon = my-app
```

Cài đặt hiện có: các giá trị trong `dunstrc` của người dùng vẫn bằng mặc định gói cũ sẽ được cập nhật sang thẻ mới khi đăng nhập hoặc tải lại cấu hình; giá trị đã tùy chỉnh được giữ nguyên. Nếu người dùng đã tùy chỉnh khóa chung `format`, các giá trị kích thước và khoảng cách cũ được giữ nguyên. Các khóa `corner_radius`, `icon_corner_radius` và `progress_bar_corner_radius` do ARGVUS quản lý.

```ini
dmenu = /usr/bin/argvus notification-action-picker
```

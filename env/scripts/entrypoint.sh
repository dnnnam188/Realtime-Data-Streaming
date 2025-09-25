#!/bin/bash

# Dừng ngay lập tức nếu có bất kỳ lệnh nào thất bại
set -e

# Hàm để kiểm tra xem Postgres đã sẵn sàng chấp nhận kết nối chưa
# Điều này đáng tin cậy hơn nhiều so với việc chỉ dùng depends_on
wait_for_postgres() {
    echo "Đang chờ Postgres sẵn sàng..."
    # Lấy thông tin kết nối từ biến môi trường của Airflow
    PG_HOST=$(echo $AIRFLOW__DATABASE__SQL_ALCHEMY_CONN | cut -d'@' -f2 | cut -d':' -f1)
    PG_PORT=$(echo $AIRFLOW__DATABASE__SQL_ALCHEMY_CONN | cut -d':' -f4 | cut -d'/' -f1)
    
    # Dùng vòng lặp để kiểm tra kết nối tới Postgres
    while ! nc -z $PG_HOST $PG_PORT; do
        sleep 1
    done
    echo "Postgres đã sẵn sàng!"
}

# Cài đặt các dependencies từ requirements.txt nếu file tồn tại
if [ -e "/opt/airflow/requirements.txt" ]; then
    echo "Bắt đầu cài đặt các thư viện từ requirements.txt..."
    pip install --upgrade pip
    pip install -r /opt/airflow/requirements.txt
    echo "Cài đặt thư viện hoàn tất."
fi

# Chỉ chạy các lệnh khởi tạo trên service webserver để tránh xung đột
# Biến AIRFLOW_COMMAND được truyền từ docker-compose
if [ "$AIRFLOW_COMMAND" = "webserver" ]; then
    wait_for_postgres
    
    echo "Bắt đầu nâng cấp database (airflow db upgrade)..."
    airflow db upgrade
    echo "Nâng cấp database hoàn tất."
    
    echo "Tạo tài khoản admin (nếu chưa tồn tại)..."
    airflow users create \
        --username admin \
        --password admin \
        --firstname Admin \
        --lastname User \
        --role Admin \
        --email admin@example.com \
        --use-random-password || true # Thêm '|| true' để lệnh không bị lỗi nếu user đã tồn tại
fi

# Bàn giao quyền điều khiển cho lệnh chính (webserver hoặc scheduler)
# "$@" sẽ lấy các đối số được truyền vào từ 'command' trong docker-compose
exec "$@"
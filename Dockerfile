#FROM mysql:5.7.44
#FROM mysql:8.0.44
#FROM mysql:8.4.7
FROM mysql:5.6.51
# 複製自定義腳本
COPY docker-entrypoint-owner.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/docker-entrypoint-owner.sh

# 將 Entrypoint 指向我們的新腳本
ENTRYPOINT ["docker-entrypoint-owner.sh"]

# 保留官方預設指令
CMD ["mysqld"]


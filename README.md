    # Moodtape

Music playlists by mood, with a MySQL database running in Docker.

## Docker commands

```bash
docker run --name moodtape-db -e MYSQL_ROOT_PASSWORD=root -d mysql:8.0
docker exec -it moodtape-db mysql -u root -p
docker start moodtape-db
```

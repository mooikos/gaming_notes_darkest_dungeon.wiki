# Teams

source [parties](https://darkestdungeon.fandom.com/wiki/Party_Combos)

## interesting parties

saved in docker database

```
docker run --detach \
  --name mysql_darkest_dungeon \
  --env MYSQL_ROOT_PASSWORD=root_password \
  --env MYSQL_USER=darkest_dungeon_user \
  --env MYSQL_PASSWORD=darkest_dungeon_password \
  --env MYSQL_DATABASE=darkest_dungeon \
  --publish 3306:3306 \
  mysql
```

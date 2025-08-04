for volume in $(docker volume ls -q); do
  in_use=$(docker ps -a --format "{{.ID}}" | while read id; do
    docker inspect "$id" | grep -q "$volume" && echo "yes" && break
  done)
  
  if [ -z "$in_use" ]; then
    echo "Removing unused volume: $volume"
    docker volume rm "$volume"
  else
    echo "Skipping in-use volume: $volume"
  fi
done

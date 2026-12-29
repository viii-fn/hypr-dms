#!/usr/bin/env bash

SRC_DIR="$HOME/hypr-dms"      # the folder holding the things you want to link
DEST_DIR="$HOME/.config"      # the folder the symlinks should go in
SELF="$(basename "$0")"       # this script's own file name ("link.sh")
BACKUP_DIR="$HOME/.config-backup-$(date +%Y%m%d-%H%M%S)"   # where old stuff goes

mkdir -p "$DEST_DIR"          # make sure the destination exists

for item in "$SRC_DIR"/*; do          # loop over every item in SRC_DIR
  [ -e "$item" ] || continue          # nothing to link (empty or missing folder)
  name="$(basename "$item")"          # strip the path, keep just the name
  dest="$DEST_DIR/$name"              # where the symlink should go

  if [ "$name" = "$SELF" ]; then      # is this item the script itself?
    echo "skipping $name"
    continue
  fi

  if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$item" ]; then
    echo "already linked $name"       # correct link is there, leave it
    continue
  fi

  if [ -e "$dest" ] || [ -L "$dest" ]; then   # something else is in the way
    mkdir -p "$BACKUP_DIR"
    if ! mv -- "$dest" "$BACKUP_DIR/$name"; then
      echo "could not back up $name, skipping" >&2
      continue
    fi
    echo "backed up $name"
  fi

  ln -s -- "$item" "$dest" && echo "linked $name"
done

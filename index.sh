#!/usr/bin/env bash 
#safe deleting script 

#check for arguments 
if [[ $# -eq 0 ]]; then
	echo "Error!!!.Usage:$0 [<del|empty|restore|list>] [<files/directories>.................]"
	exit 1
fi

bin=~/.trash

#create the bin folder if not existing
[[ ! -d  "$bin" ]] && mkdir "$bin"

moveTobin(){
#loop over the content of the current dir 
for i in "$@" ;do 
#check for dir/file existence 
if [[ -e "$i" ]];then
  name=$(basename "$i")
  target="$bin/$name"
#check if target already exist in bin 
if [[ -e "$target" ]];then  
#assgin timestamp to target 
target=${target}.$(date +%F_%H-%M-%S)
fi 
#move to bin
mv "$i" "$target" 
echo "Moved to trash:$i"
else
    echo -e "Warning: '$i' not found — skipped"
fi 
done 
}


restoreFrombin() {
  for i in "$@"; do
    if [[ ! -e "$bin/$i" ]]; then
      echo "Warning: '$i' not found in trash — skipped"
      continue
    fi
    mv "$bin/$i" .
    echo "Restored: $i → $(pwd)/$i"
  done
}

emptyTrash(){
           if [[ -z "$(ls -A "$bin" 2>/dev/null)" ]]; then
             echo "Trash is already empty"
           else
             rm -rf "${bin:?}"/*
             echo "Trash emptied"
           fi
    
}

listTrashItems(){
       if [[ -z "$(ls -A "$bin" 2>/dev/null)" ]]; then
         echo "Trash is empty"
       else
         ls -lh "$bin"
       fi
}

arg=$1

case "$arg" in
  del)
    shift
    if [[ $# -eq 0 ]]; then
      echo "Usage: $0 del <file...>"
      exit 1
    fi
    moveTobin "$@"
    ;;
  ls|list)
    listTrashItems
    ;;
  restore)
    shift
    if [[ $# -eq 0 ]]; then
      echo "Usage: $0 restore <file...>"
      exit 1
    fi
    restoreFrombin "$@"
    ;;
  empty)
    emptyTrash
    ;;
  *)
    echo "Error: unknown command '$arg'"
    echo "Usage: $0 <del|restore|list|empty> [files...]"
    exit 1
    ;;
esac
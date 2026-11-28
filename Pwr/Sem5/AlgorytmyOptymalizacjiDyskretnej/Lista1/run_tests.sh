#!/bin/bash
cd "$(dirname "$0")"

run() {
  echo ">> $1 < $2"
  ./$1 < "$2"
  echo
}

run_zad1() {
  local file=$1
  shift
  echo ">> zad1 $* < $file"
  ./zad1 "$@" < "$file"
  echo
}

# Zad 1
for f in tests/zad1/fig*.txt tests/zad1/custom*.txt; do
  [[ -f "$f" ]] || continue
  run_zad1 "$f" DFS
  run_zad1 "$f" BFS
done

# Zad 2
for f in data/2/g2*.txt tests/zad2/custom*.txt; do
  [[ -f "$f" ]] || continue
  run zad2 "$f"
done

# Zad 3
for f in data/3/g3-*.txt tests/zad3/custom*.txt; do
  [[ -f "$f" ]] || continue
  run zad3 "$f"
done

# Zad 4
for f in data/4/*.txt tests/zad4/custom*.txt; do
  [[ -f "$f" ]] || continue
  run zad4 "$f"
done

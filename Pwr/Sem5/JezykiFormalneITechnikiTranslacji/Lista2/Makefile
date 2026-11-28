CXX      := g++
CXXFLAGS := -O2 -std=c++17

.PHONY: all clean run

all: zad1 zad2 zad3 zad4

zad%: zad%.l
	flex -o zad$*.c $<
	$(CXX) $(CXXFLAGS) -o $@ zad$*.c

run: all
	./zad1 < cases/test1.txt
	./zad2 < cases/test2.adb
	./zad3 cases/test3.cpp
	./zad3 -d < cases/test3.cpp
	printf '%s\n' '2 3+4*' '1 2 3 4 + * -' '-1 2 -3 4 + * -' \
		'8 -7 6 -5 4 * -3 % / - +' '2 3 2 ^ ^' '2 3+*' '2 3 4 +' '2.4 3+' | ./zad4

clean:
	rm -f zad1 zad2 zad3 zad4 zad1.c zad2.c zad3.c zad4.c

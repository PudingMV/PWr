CXX      := g++
CXXFLAGS := -O2 -std=c++17 -Wall -Wextra

.PHONY: all clean test

all: FA KMP

FA: zad1.cpp
	$(CXX) $(CXXFLAGS) -o FA zad1.cpp

KMP: zad2.cpp
	$(CXX) $(CXXFLAGS) -o KMP zad2.cpp

clean:
	rm -f FA KMP

define run_pair
	@echo ">> KMP $(1) tests/$(2)"
	@./KMP $(1) tests/$(2)
	@echo ">> FA $(1) tests/$(2)"
	@./FA $(1) tests/$(2)
	@echo
endef

test: all
	$(call run_pair,aba,ababa.txt)
	$(call run_pair,aa,aaaa.txt)
	$(call run_pair,aba,xyz.txt)
	$(call run_pair,ab,ababab.txt)
	$(call run_pair,a,a.txt)
	$(call run_pair,hello,hello.txt)
	$(call run_pair,abcd,ab.txt)
	$(call run_pair,issi,mississippi.txt)
	$(call run_pair,ababaca,fig349.txt)

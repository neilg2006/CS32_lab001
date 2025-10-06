# Makefile for lab00, Neil Gadagkar, CS32, W25

cxx=clang++
# cxx=g++

helloWorld: helloWorld.o
	${CXX} helloWorld.o -o helloWorld

helloWorld.o: helloWorld.cpp
	${CXX} -c helloWorld.cpp

clean:
	/bin/rm -f *.o helloWorld lab00Test

lab00Test: lab00Test.o tddFuncs.o arrayFuncs.o
	${CXX} lab00Test.o tddFuncs.o arrayFuncs.o -o lab00Test

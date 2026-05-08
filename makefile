build:
	rm -f ./a.out
	gcc -std=c11 -g -Wall -pedantic -Werror main.c nupython.o -lm -Wno-psabi -Wno-unused-variable -Wno-unused-function 

run:
	./a.out

valgrind:
	rm -f ./a.out
	gcc -std=c11 -g -Wall -pedantic -Werror main.c nupython.o -lm -Wno-psabi -Wno-unused-variable -Wno-unused-function 
	valgrind --tool=memcheck --leak-check=full --track-origins=yes ./a.out

valgrindf:
	rm -f ./a.out
	gcc -std=c11 -g -Wall -pedantic -Werror main.c nupython.o -lm -Wno-psabi -Wno-unused-variable -Wno-unused-function 
	valgrind --tool=memcheck --leak-check=full --track-origins=yes ./a.out "$(file)"

clean:
	rm -f ./a.out
  
submit:
	/gradescope/gs submit 1288072 8121022 main.c

commit:
	git add .
	git commit -m "$(msg)"

push:
	git push


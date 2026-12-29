echo Building GB game

rgbasm -Werror -Weverything -o main.o main.asm
rgbasm -Werror -Weverything -o sample.o sample.asm

rgblink --dmg --tiny --map test.map --sym test.sym -o test.gb main.o sample.o

rgbfix --title game --pad-value 0 --validate test.gb

echo Build complete
pause
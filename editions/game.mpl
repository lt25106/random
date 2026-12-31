randomize():
answer := rand(0..100)():
attempts := 0:
do
    printf("Guess 0 to 100: "):
    n := readstat():
    if not type(n, integer) then next end if:
    attempts := attempts + 1:
    if n = answer then
        printf("Correct! Guesses taken: %d\n", attempts):
        break
    elif n < answer then printf("Too low!\n"):
    else printf("Too high!\n"):
    end if:
end do:

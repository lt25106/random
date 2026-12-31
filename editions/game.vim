function! GuessGame() abort
  let answer = rand() % 101
  let tries = 0
  while 1
    let line = input('Guess 0 to 100: ')
    if empty(line) | return | endif
    if line !~# '^\d\+$' | continue | endif
    let n = str2nr(line)
    if n > 100 | continue | endif
    let tries += 1
    if n == answer
      echo 'Correct! Guesses taken: ' . tries
      return
    endif
    echo n < answer ? 'Too low!' : 'Too high!'
  endwhile
endfunction
call GuessGame()

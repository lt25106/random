<script>
  const answer = Math.floor(Math.random() * 101)
  let n, attempts = 0, hint = "Guess 0 to 100", won = false
  function submit(event) {
    event.preventDefault()
    if (won || !Number.isInteger(n) || n < 0 || n > 100) return
    attempts++
    won = n === answer
    hint = won ? "Correct! Guesses taken: " + attempts : n < answer ? "Too low!" : "Too high!"
    n = undefined
  }
</script>

<form on:submit={submit}>
  <label>{hint} <input type="number" min="0" max="100" required bind:value={n} disabled={won} /></label>
  <button disabled={won}>Guess</button>
</form>

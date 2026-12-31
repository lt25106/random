(let [answer (rand-int 101)]
  (loop [attempts 0]
    (print "Guess a number between 0 and 100: ")
    (flush)
    (when-let [line (read-line)]
      (let [guess (parse-long line)]
        (cond
          (not (and guess (<= 0 guess 100))) (recur attempts)
          (= guess answer) (println "Correct! Guesses taken:" (inc attempts))
          :else (do
                  (println (if (< guess answer) "Too low!" "Too high!"))
                  (recur (inc attempts))))))))

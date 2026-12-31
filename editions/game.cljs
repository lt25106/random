(ns game (:require ["node:readline" :as rl]))
(def answer (rand-int 101))
(def attempts (atom 0))
(def lines (.createInterface rl #js {:input js/process.stdin}))
(println "Guess a number from 0 to 100")
(.on lines "line"
  (fn [line]
    (when (and (not (.-closed lines)) (re-matches #"[0-9]+" line))
      (let [guess (js/Number line)]
        (when (<= guess 100)
          (swap! attempts inc)
          (if (= guess answer)
            (do (println "Correct! Guesses taken:" @attempts) (.close lines))
            (println (if (< guess answer) "Too low!" "Too high!"))))))))

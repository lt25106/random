;;; Load into a Common Lisp REPL and call (guess 50) for each turn.
(defparameter *game-random-state* (make-random-state t))

(defun new-game ()
  (let ((answer (random 101 *game-random-state*))
        (attempts 0)
        (won nil))
    (lambda (number)
      (cond (won "Game over. Call (restart-game) to play again.")
            ((not (typep number '(integer 0 100))) "Enter an integer from 0 to 100.")
            (t
             (incf attempts)
             (cond ((< number answer) "Too low!")
                   ((> number answer) "Too high!")
                   (t (setf won t)
                      (format nil "Correct! Guesses taken: ~D" attempts))))))))

(defparameter *game* (new-game))

(defun restart-game ()
  (setf *game* (new-game))
  "Guess a number between 0 and 100.")

(defun guess (number)
  (funcall *game* number))

# pragma version ^0.4.0
target: uint256
attempts: public(uint256)
hint: public(String[24])
won: public(bool)

@deploy
def __init__():
    self.target = convert(block.prevrandao, uint256) % 101
    self.hint = "Guess 0 to 100"

@external
def guess(n: uint256):
    assert not self.won and n <= 100
    self.attempts += 1
    if n == self.target:
        self.won = True
        self.hint = "Correct!"
    elif n < self.target:
        self.hint = "Too low!"
    else:
        self.hint = "Too high!"

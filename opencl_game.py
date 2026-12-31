"""Play OpenCL.cl on the default OpenCL device."""
from pathlib import Path
from secrets import randbits

import numpy as np
import pyopencl as cl

context = cl.create_some_context(interactive=False)
queue = cl.CommandQueue(context)
source = Path(__file__).with_name("OpenCL.cl").read_text()
play = cl.Program(context, source).build().play
state = np.zeros(3, dtype=np.int32)
flags = cl.mem_flags.READ_WRITE | cl.mem_flags.COPY_HOST_PTR
buffer = cl.Buffer(context, flags, hostbuf=state)
seed = np.uint32(randbits(32))

while True:
    try:
        guess = int(input("Guess a number between 0 and 100: "))
    except EOFError:
        break
    except ValueError:
        continue
    if not 0 <= guess <= 100:
        continue
    play(queue, (1,), None, buffer, seed, np.int32(guess))
    cl.enqueue_copy(queue, state, buffer).wait()
    _, attempts, hint = state
    if hint == 0:
        print("Correct! Guesses taken:", attempts)
        break
    print("Too low!" if hint < 0 else "Too high!")

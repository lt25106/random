// One work item owns the round. State holds answer, attempts and hint.
__kernel void play(__global int *state, uint seed, int guess) {
    if (state[1] == 0) {
        seed ^= seed << 13;
        seed ^= seed >> 17;
        seed ^= seed << 5;
        state[0] = seed % 101;
    }
    if (guess < 0 || guess > 100) return;
    state[1]++;
    state[2] = (guess > state[0]) - (guess < state[0]);
}

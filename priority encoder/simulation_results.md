# Simulation Results

## Console Output

```text
Time    Input        Output

0       00000001     000
10      00000010     001
20      00000100     010
30      00011000     100
40      00110000     101
50      11000000     111
60      11111111     111
70      00000000     000
```

## Expected Behavior

- Only one active input → Corresponding binary output.
- Multiple active inputs → Highest-priority input is encoded.
- No active input → Output is `000`.

## Waveform Summary

| Time (ns) | Input | Output |
|-----------|-------|--------|
| 0 | 00000001 | 000 |
| 10 | 00000010 | 001 |
| 20 | 00000100 | 010 |
| 30 | 00011000 | 100 |
| 40 | 00110000 | 101 |
| 50 | 11000000 | 111 |
| 60 | 11111111 | 111 |
| 70 | 00000000 | 000 |
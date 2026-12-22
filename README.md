# Numerical Methods in Tunisia

Three numerical methods applied to two design problems from Tunisian craft, solved by hand and in MATLAB, with an interactive web page.

| Problem | Method | Result | Iterations |
|---|---|---|---|
| The chechia: radius from 933 cm² of wool | Regula Falsi | r ≈ 8.999598 cm | 10 |
| The chechia: radius from 933 cm² of wool | Secant | r ≈ 8.999598 cm | 5 |
| The mosaic: area of three tile shapes | Gauss-Seidel | 12, 25 and 28.27 cm² | 12 (Jacobi: 35) |

**Takeaway:** there is no single best method. The right method depends on the problem.

## Files

- `index.html`: the interactive website
- `RF_chechia.m`: Regula Falsi
- `Secant_chechia.m`: Secant
- `Compare_chechia.m`: error comparison of the two methods
- `GS_mosaic.m`: Gauss-Seidel

## Author

Aya Abdelkader Belataris, King Khalid University. Numerical Analysis course project, supervised by Dr. Salwa Yahya.

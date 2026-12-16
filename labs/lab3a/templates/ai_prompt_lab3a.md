I am a student learning R with the tidyverse. Write an R function called
`my_moe_proportion()` that computes the margin of error (MOE) of a proportion
p = num / den from American Community Survey data, where the numerator is a
subset of the denominator. It takes four arguments, `num`, `num_moe`, `den`
and `den_moe`: numeric vectors of the same length holding the estimates and
their 90% margins of error. It returns a numeric vector with one MOE per
element. Apply these rules in this order:
(1) p = num / den, and the MOE is sqrt(num_moe^2 - p^2 * den_moe^2) / den;
(2) if the value under the square root is negative, use
sqrt(num_moe^2 + p^2 * den_moe^2) / den instead;
(3) if p equals 1, the MOE is num_moe / den, whatever rules 1 and 2 give;
(4) if den is 0, the MOE is NA.
Example: `my_moe_proportion(c(665, 50, 40, 0), c(220, 10, 15, 14), c(2827, 60, 40, 0), c(388, 30, 12, 14))`
returns approximately `c(0.0708, 0.4488, 0.375, NA)`.
Use base R or dplyr only, and put a comment on every step for a beginner.

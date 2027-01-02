# What is the probability that the sum of the digits of a randomly constructed 6-digit integer is at least 52?
# https://x.com/probnstat/status/1918383582734700711
outcomes <- list(
  c(6,0,0,0,0,0,0,0,0,0), # 6*9
  c(5,1,0,0,0,0,0,0,0,0), # 5*9 + 8
  c(5,0,1,0,0,0,0,0,0,0), # 5*9 + 7
  c(4,2,0,0,0,0,0,0,0,0)  # 4*9 + 2*8
)
sum(sapply(outcomes, function(x) dmultinom(x, prob=rep(.1,10))))
# sum(sapply(outcomes, dmultinom, prob=rep(.1,10)))
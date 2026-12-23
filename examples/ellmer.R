#!/usr/bin/env Rscript

library(ellmer)

chat <- chat_openai_compatible(
  base_url = "https://lumen.computes.illinois.edu/v1",
  name = "Lumen",
  model = Sys.getenv("LUMEN_MODEL"),
  credentials = function() Sys.getenv("LUMEN_API_KEY")
)

chat$chat("What is the cube root of 125? Give a brief answer.")

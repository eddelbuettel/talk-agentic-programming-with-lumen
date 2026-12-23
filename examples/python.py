#!/usr/bin/python3

import os
from openai import OpenAI

client = OpenAI(
    base_url="https://lumen.computes.illinois.edu/v1",
    api_key=os.environ["LUMEN_API_KEY"],
)

resp = client.chat.completions.create(
    model=os.environ["LUMEN_MODEL"],
    messages=[{
        "role": "user",
        "content": "What is the cube root of 125? Give a brief answer.!"
    }],
)

print(resp.choices[0].message.content)

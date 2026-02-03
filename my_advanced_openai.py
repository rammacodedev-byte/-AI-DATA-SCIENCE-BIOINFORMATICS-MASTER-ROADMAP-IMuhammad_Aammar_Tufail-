import os
from openai import OpenAI

# -----------------------------
# 1. Fetch API key from env
# -----------------------------
api_key = os.getenv("OPENAI_API_KEY")
if not api_key:
    raise ValueError("OPENAI_API_KEY is not set. Please set your environment variable.")

# -----------------------------
# 2. Initialize OpenAI client
# -----------------------------
client = OpenAI(api_key=api_key)

# -----------------------------
# 3. Function to call GPT
# -----------------------------
def generate_response(prompt: str):
    try:
        response = client.responses.create(
            model="gpt-5-nano",
            input=prompt,
            store=True
        )
        return response.output_text
    except Exception as e:
        print("OpenAI API error:", e)
        return None

# -----------------------------
# 4. Advanced: Multiple prompts
# -----------------------------
prompts = [
    "write a haiku about AI",
    "write a motivational quote about learning",
    "write a short story about a robot exploring space"
]

for p in prompts:
    print(f"\nPrompt: {p}")
    result = generate_response(p)
    if result:
        print("Response:\n", result)
    else:
        print("Failed to get response.")

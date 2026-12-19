# code_toaster

### What's it for?
Reviews C code and provides structured feedback using the Gemini API.


### How to use it

You need Ruby and a Gemini API key. The app uses Ruby's standard library, so no
additional gems are required.

1. Set your API key in the environment. Replace the placeholder with your key:

   ```sh
   export GEMINI_KEY="your-gemini-api-key"
   ```

2. Put the C source you want reviewed in `main.c` in the project directory.
3. From the project directory, run:

   ```sh
   ruby reviewer.rb
   ```

4. Open the generated `review.html` in a browser. It displays the source code
   and any findings, including each finding's line number, severity, issue, and
   suggested fix.

Keep your API key private; do not add it to source files or commit it.

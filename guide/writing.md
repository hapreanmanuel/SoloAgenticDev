# Writing

Task files and project documents follow seven rules, so the developer and every agent read them the
same way:

- **One term, one meaning.** The same word names the same thing every time, with no synonyms.
  A project with its own terms defines them in one document.
- **One item per line.** Each instruction, acceptance criterion or plan step gets its own line.
  Steps in order are a numbered list.
- **Active voice.** Each sentence names who does what.
- **Short sentences.** At most 20 words for an instruction, 25 for a description.
- **Certainty as stated.** A hedge stays a hedge: "may have failed" never becomes "failed". This
  matters most in evidence, stated defaults and pull requests.
- **Headings say what their section holds.** A reader picks a section from the list of headings
  alone.
- **Readable where it renders.** GitHub wraps the text in tables, but not in code blocks, and it
  shows front matter as one wide table. A document people read has no front matter: its fields are
  a list under its title. A table holds short values in a few columns; where several columns need
  full sentences, a list reads better. Lines in code blocks stay under about 100 characters.

Agents read a document longer than about 300 lines in parts. They read its headings first, or its
index where it has one, then only the sections the work needs. They find a section by searching
for its heading and read up to the next heading of the same level. They read the whole document
only when the work concerns most of it, such as a review of that document.

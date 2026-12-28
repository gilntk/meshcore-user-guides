# Content development guide

This is the content development guide for the project. It covers how the
guides are written and how their source is put together: file organization,
Pandoc Markdown, images, and how interface text appears on the page. It
applies to every contributor, human or AI, and to every file in `docs/`.

Terminology lives in a separate file, `wordlist.md`. Topic types, front
matter, and the blocks you can use are defined in `spec/topic-types.md`,
and `tools/validate-topic-files` enforces them.

## Topic types and structure

The guides follow DITA's information architecture: every topic is one type,
and each type has a set shape. There's no DITA tooling. You write plain
Markdown files and follow that shape by hand.

- **Concept** — Explains what something is or how it works.
- **Task** — Walks through doing one thing, with numbered steps and a
  result, and prerequisites when there are any.
- **Reference** — Added later, when the guides need it.

To the reader, every topic is a title and a first paragraph, followed by
more paragraphs, lists, and images. Write the title as the topic's level-1
heading, in the usual Markdown way (one `#`). The first paragraph, also
known as the short description, goes in the front matter, after
`description:`. What you write below the title starts with the second
paragraph and continues from there, with more headings, lists, images, and
inline markup.

This is a bit of a workaround. It's how DITA's information architecture
fits into hand-written Markdown.

The guides use Pandoc Markdown, a version of Markdown that adds a few blocks
for things plain Markdown can't do, such as putting text beside a
screenshot. They're described under General authoring and Images.

The templates make this easier. `templates/concept.md` and
`templates/task.md` already have the front matter fields, the title, and
the required sections in place. Copy the matching one to start a new topic,
and fill it in.

### Writing task topics

A task walks the reader through doing one thing. Start from
`templates/task.md`.

- **Title:** a verb and its object, such as "Create a private channel".
- **Description:** the context. Say when or why the reader would do this
  task. Don't repeat the title or the steps.
- **Prerequisites (optional):** what must be true before the reader starts,
  such as a paired radio. Leave the `prereq` block out if there's nothing to
  set up first.
- **Steps:** one action per step, as a numbered list inside the `steps`
  block. Start every step with `1.`, and the build numbers them in order
  (1, 2, 3). To put a screenshot beside a step, wrap the step in a `pair`.
  See `templates/task.md` for how this looks.
- **Result:** what the reader has when they're done, such as "The channel
  appears in your Channels list."
- **Subordinate procedures (optional):** a task has one main procedure, in
  its `steps` block. It can also include short subordinate procedures that
  serve the same workflow, such as another way to reach the same result.
  Give each one its own heading and write it as a plain numbered list, not a
  `steps` block. Number those steps yourself (`1.`, `2.`), since only the
  `steps` block numbers them for you. If a procedure stands on its own, so a
  reader might come looking for just that, make it a separate task topic.

## Files and structure

- Write one topic per file, in `docs/`. A chapter is made of one or more
  topics. Start each topic from the matching template in `templates/`.
- Name each file after its topic's front matter `id`: `<id>.md`. Chapter
  order is set in the book configuration, not by file names.
- Give each topic one level-1 heading, its title. It doesn't need an ID;
  the topic's `id` serves as its ID.
- Start every title and heading with a noun (for a concept or a section
  that describes something) or a verb (for a task), such as "Message
  flooding" or "Send a direct message". Don't start with a question word
  such as why, how, what, where, or when. The exception is an FAQ, where
  each heading is the reader's question.
- Give every section you link to an explicit ID (`{#section-id}`) so links
  survive heading edits. Link with `[Section title](#section-id)`.

## General authoring

### Notes and warnings

Use these to set a short piece of text apart from the flow of the topic:

- **Note** — Something worth knowing that isn't part of the main path,
  including a shortcut or an easier way to do something.
- **Warning** — Something that can lose data or cause a problem the reader
  can't easily undo.

Keep each one to a sentence or two, and use them sparingly, so they still
stand out.

Each one is a fenced div, a block that Pandoc Markdown provides. Write it
like this, with `note` or `warning` after the opening colons:

```
::: note
Text of the note.
:::
```

### Term lists

When a list introduces terms and describes each one, write the term in
bold, then a spaced em dash, then a description of one or two full
sentences. Start it with a capital letter and end it with a period. Don't
use a colon after the term.

```
- **Channels** — Group conversations that anyone with the channel can read.
```

### Comments

We accept inline comments in the usual HTML form, which Pandoc Markdown
allows. Comments don't appear on the website or in the PDF.

```
<!-- A comment for other writers. -->
```

When something needs checking against the app, start the comment with
`VERIFY:`. Run `grep -rn "VERIFY:" docs` before a release; none should
remain.

## Writing style

### Commas before "and"

Use a comma before a coordinating conjunction, such as *and*, *but*, or
*or*, when it joins 2 independent clauses. Don't use a comma when the
conjunction joins 2 parts of a single clause, such as a compound
predicate or a compound object.

The following examples show 1 sentence that takes a comma and 2 that
don't:

- **Independent clauses (comma):** The app saves the message, and it
  retries if delivery fails.
- **Compound predicate (no comma):** The app saves the message and
  retries if delivery fails.
- **Compound object (no comma):** Chooses which contacts appear on the
  map and how they're shown.

When *and* joins 2 commands, they share an understood "you", so treat
them as a compound predicate and leave the comma out: Tap **Save** and
wait for the checkmark. Add a comma only when the commands are long enough
that a pause helps the reader.

In a list of 3 or more items, use the serial comma: repeaters, room
servers, and other users.

### Numbers

Write numbers as numerals, including 0 through 9, so readers can match
them to what's on the screen. Write 3 buttons, not three buttons.

### Punctuation and quotation marks

Put commas and periods outside quotation marks that surround literal text,
such as a label or a value.

- **Right:** the button labeled "Save".
- **Wrong:** the button labeled "Save."

Better still, use **bold** for labels and `code` for raw values, so no
quotation marks are needed.

### Example people

Use Alice and Bob as the example people in text and screenshots, never
real users' names.

### Pointing back

When you point back to an idea you just stated, use "this", not "that",
which suggests distance. Better still, name the idea again instead of
using a vague pointer.

## Images

Images go in `media/<chapter-slug>/` and are inserted with an ID and alt
text. Use lowercase, hyphenated file names that describe what's shown, never
the capture date.

Start every image and clip path with `/`, as in `/media/chapter-slug/image-name.png`.
The leading slash means "from the top of the repo," so the path works from
any topic file, in both the website and the PDF.

Captions are optional. Decide chapter by chapter whether a caption adds
something the surrounding heading and text don't, such as the key to an
annotated screenshot. To leave one out, keep the square brackets empty:
`![](/media/chapter-slug/image-name.png){...}`. When a section leaves out
captions, say why in an HTML comment at the top of the section.

### Alt text

Every image and video must have alt text, so the documentation is accessible
to readers who use a screen reader or can't load images. A figure without alt
text isn't ready to publish.

- Write alt text in the `alt` attribute, separate from the caption. The
  caption names the figure; the alt text describes it.
- Describe what a sighted reader would take from the image, in the order
  they'd scan it: top to bottom, left to right. Say where things are on the
  screen ("along the bottom", "on the right edge") and what state they're in
  ("the Contacts tab is highlighted").
- For annotated screenshots, name each numbered region and where it sits.
- Use full sentences. Don't start with "Image of" or "Picture of"; start with
  what it is, such as "A phone screenshot of…".

### Screenshots

Put new screenshots in `media/incoming/` as you take them, with their
original date-stamped file names. Git ignores that folder. Once a batch is
sorted, cropped, outlined, and renamed into `media/<chapter-slug>/`, the
originals can be deleted from `media/incoming/`.

Keep every working file in `media/incoming/`: originals, uncropped versions,
recordings, and contact sheets. Only finished images that a topic uses go in
`media/<chapter-slug>/`.

To draw attention to one part of a screenshot, such as an open menu, fade
the rest of the screen toward white. Don't darken it. A dark area prints as a
large gray block that uses a lot of toner and turns muddy on grayscale
printers.

Insert phone screenshots as PNG. Inside a `pair`, leave out `width`; the
stylesheet sizes them. Outside a `pair`, use `width=40%`, which keeps them
readable in the PDF.

Crop every screenshot to the outline of the phone, with no drop shadow and
no padding around it. On a Mac, take window screenshots without the shadow:
press Cmd-Shift-4, then Space, then hold Option while you click the window.
An annotated screenshot can keep just enough transparent margin for its
number badges; widen its `width` so the phone shows at the same size as the
others.

Draw a 2-pixel mid-gray outline (RGB 168, 172, 180) around the phone's
edge on every screenshot without callouts, so light screens don't blend into
a white page. The outline follows the phone's rounded corners and sits just
outside its edge, with transparent space beyond it. Annotated screenshots
with numbered callouts don't get the outline.

```
![Caption sentence.](/media/chapter-slug/image-name.png){#fig:image-name width=40% alt="Description of the screen."}
```

### Text beside a screenshot

Put text beside a screenshot with a `pair` block. The text goes on the
left and the screenshot on the right. A `pair` holds one screenshot, and it
works around paragraphs or inside numbered steps. Don't add `width` to an
image inside a `pair`; the layout sets the size.

In a procedure, a still screenshot goes beside one step: the step it shows.
Put that step, and any paragraphs that belong to it, in the `pair`. Leave
the other steps outside the `pair`, so they run the full width of the page.
If a screenshot fits more than one step, choose the step whose action or
result it shows best.

A looping video can show several steps in motion, so all the steps it shows
can go beside it.

Like notes and tips, a `pair` is a fenced div:

```
::: pair
Text that goes with the screenshot.

![](/media/chapter-slug/image-name.png){alt="Description of the screen."}
:::
```

### Looping videos

On the website, use a short looping WebM to show an action, such as a
gesture or a screen changing. Insert it with a `screen-loop` block, usually
inside a `pair`. Put the description of the action in `alt`; the build
makes it the video's accessible label.

```
::: {.screen-loop src="/media/chapter-slug/video-name_app-1.47.webm" alt="Description of the action."}
:::
```

The PDF can't play video, so it shows the clip's last frame instead, as a
PNG with the same file name (`video-name_app-1.47.png`). It's made by
`tools/keyframes` and committed alongside the clip.

## UI text

- **Bold** every label exactly as the app shows it, including its
  capitalization.
- Describe an icon that has no label by its shape the first time it
  appears, then use its name from `wordlist.md`.
- Give every icon-only button a name in words, with the icon as a visual
  hint in parentheses. Screen readers read a bare symbol by its character
  name, or not at all, which tells the listener nothing.
- Call a three-dot (⋮) button the **row menu**, written as "the row menu
  (⋮)". Say whose row it is when that isn't clear: "the header's row menu",
  "a contact's row menu".
- Write menu paths with ▸ between bold labels: **Menu ▸ Item**.
- Use `code` only for things the reader types or sees as raw values, such as
  channel names, public keys, and CLI commands.

## Gestures and verbs

| Use | Don't use |
|---|---|
| tap | click, press, select (for touch targets) |
| touch and hold | long-press, press and hold, tap and hold, long-tap |
| swipe | slide |
| drag | pan, slide (moving a map or an item) |
| pinch | pinch-zoom, spread (zooming in or out) |
| enable / disable | turn on / turn off, toggle (for switches) |
| enter | type in, input (for text fields) |
| choose | select, pick (for lists and menus) |

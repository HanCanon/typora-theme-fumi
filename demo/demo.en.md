# On Writing a Letter by Hand

*A demo document for the Fumi theme. Open it in Typora, then switch between Fumi Green and Fumi Blue in the Themes menu. Inline math and diagrams need to be turned on in the Markdown preferences.*

A letter asks for very little: a sheet of paper, a pen, and **an hour nobody else has claimed**. What it gives back is harder to measure. The reader can hold it, fold it, lose it in a drawer, and *find it again* twenty years later, still in your handwriting.

[toc]

## Before You Begin

Clear the desk. Put the phone in ***another room***, not merely face down. Then gather what you need:

- Paper that takes ink well
  - Laid paper, with its faint ribbed lines
  - Wove paper, smooth and even
    - Heavier sheets show less ink on the back
- A pen you enjoy holding
- An envelope, <u>chosen before you fold</u>

> [!TIP]
> Try the ink on a corner of the same paper first. If the line spreads like a small river, change the paper or the pen.

### Choosing the Ink

Most writers need only one bottle. The shelf beside my desk disagrees.

| Ink | Character | Water resistance | On my shelf |
| :--- | :--- | :---: | ---: |
| Dye-based | Bright, easy to clean | Low | 12 |
| Pigment | Dense and permanent | High | 3 |
| Iron gall | Darkens as it dries | High | 1 |
| Carbon black | Deep, matte black | High | 2 |

Iron gall ink was the common ink of European manuscripts for centuries[^1]. It goes on pale and turns <mark>nearly black</mark> as it meets the air.

[^1]: It is made from oak galls, iron sulfate and gum arabic. Old recipes can be acidic enough to eat through the page.

#### A Word of Warning

> [!WARNING]
> Traditional iron gall ink can clog a fountain pen. Use a dip pen, or an ink made for fountain pens.

> [!CAUTION]
> Never leave a candle burning beside loose paper while you look for a stamp.

## Writing It

> I have made this letter longer than usual, only because I have not had time to make it shorter.
>
> — Blaise Pascal, *Provincial Letters*, XVI, 1656

Pascal's apology still holds. A good letter is usually a ~~long~~ short one, written in this order:

1. Say where you are and what the light is doing.
2. Answer whatever they asked last time.
3. Tell one story, properly.
   1. Begin in the middle.
   2. Leave out the lesson.
4. Ask a question, so that they have a reason to reply.

Close it simply:

Yours ever,  
M.  
*Christmas Eve, by the window*

##### Keeping a Draft

A draft may live on the computer. Press <kbd>⌘</kbd> + <kbd>S</kbd>, call it `letter-draft.md`, and copy it out by hand afterwards.

###### Small print

The copy always comes out better than the draft.

---

## Folding and Sealing

![A pelican riding a bicycle, in the manner of an old engraving](assets/pelican.en.svg)

*Plate 1. Pelecanus velocipedis, after my grandfather's description. Nobody believed him.*

Paper in the A series keeps its shape when it is halved, because its sides are in the ratio $\sqrt{2} : 1$. The height of sheet $A_n$, in metres, is

$$
h_n = 2^{\frac{1}{4} - \frac{n}{2}}, \qquad \frac{h_n}{w_n} = \sqrt{2}
$$

so each fold across the middle turns a sheet into the next size down. A C6 envelope, 162 by 114 mm, holds an A6 sheet flat:

```python
# Size of an A-series sheet, in millimetres
def a_series(n: int) -> tuple[int, int]:
    height = 1000 * 2 ** (0.25 - n / 2)
    width = height / 2 ** 0.5
    return int(width), int(height)

for n in (4, 5, 6):
    print(f"A{n}:", a_series(n), "folds for C6:", 6 - n)
```

```
A4: (210, 297) folds for C6: 2
A5: (148, 210) folds for C6: 1
A6: (105, 148) folds for C6: 0
```

> [!NOTE]
> Before envelopes were common, letters were folded, tucked and sealed so that the sheet was its own envelope.

```mermaid
flowchart LR
    A[Finish the letter] --> B{Is the ink dry?}
    B -->|Not yet| C[Make tea]
    C --> B
    B -->|Yes| D[Fold]
    D --> E([Seal and post])
```

## Before Posting

- [x] Sign it
- [x] Address the envelope
- [ ] Find a stamp
- [ ] Walk to the post box

> [!IMPORTANT]
> Write your own address on the back. A letter that cannot be delivered should at least be able to come home.

<details>
<summary>Where the hour goes</summary>
Mostly to the first sentence. After that, the pen seems to know the way.
</details>

```mermaid
pie title One hour of letter writing
    "Looking out of the window" : 25
    "Writing" : 20
    "Finding the stamp" : 10
    "Tea" : 5
```

For the longer history, begin with the article on [letters](https://en.wikipedia.org/wiki/Letter_(message)).

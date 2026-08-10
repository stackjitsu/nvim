# Vim Motion Practice

Use this file as a safe practice buffer.

Open it with:

```vim
:e ~/.config/nvim/VIM_MOTION_PRACTICE.md
```

Your config uses **capital WASD** as an extra movement layer:

```text
W = up       A = left       S = down       D = right
```

The classic Vim movement keys still work too:

```text
      k                 W
  h   j   l         A   S   D
left down right   left down right
      up                up
```

Important: lowercase and uppercase are different in Vim:

```text
w != W
 a != A
 s != S
 d != D
```

Lowercase `w/a/s/d` keep normal Vim behavior. Capital `W/A/S/D` are movement in your config.

---

## 1. Hand position

### Classic Vim `hjkl`

On a QWERTY keyboard:

```text
Right hand home row:

index   middle   ring   pinky
  j       k       l       ;

Vim movement cluster:

      k
  h   j   l
```

Default Vim meaning:

```text
h = left
j = down
k = up
l = right
```

Why `j` has a bump: your right index finger rests on `j`.

### Your capital WASD layer

```text
Left hand game cluster:

      W
  A   S   D
```

Meaning in your Neovim config:

```text
W = up
A = left
S = down
D = right
```

Use whichever feels better. The goal is to stop reaching for arrow keys.

---

## 2. Counts: numbers before motions

Numbers repeat a motion or command.

Examples:

```vim
5W      move up 5 lines
5S      move down 5 lines
10D     move right 10 characters
10A     move left 10 characters
```

Classic equivalents still work:

```vim
5k      move up 5 lines
5j      move down 5 lines
10l     move right 10 characters
10h     move left 10 characters
```

Practice here:

```text
line 01: move around this block
line 02: move down with S or j
line 03: try 3S from line 01
line 04: try 2W from line 04
line 05: try 4S then 4W
line 06: counts reduce repeated tapping
line 07: use 6S to jump downward
line 08: use 6W to jump upward
line 09: stop using arrow keys
line 10: return to the top with gg
```

---

## 3. Word motions

Lowercase word motions are unchanged.

```text
w = next word start
b = previous word start
e = end of word
```

Practice line:

```text
alpha beta gamma delta epsilon zeta eta theta
```

Try:

```vim
w       next word
3w      jump forward 3 words
b       previous word
2b      jump back 2 words
e       end of word
```

Capital original `W` was replaced by movement, so use:

```vim
<Space>mW
```

for original capital `W`, next WORD.

---

## 4. Line motions

```text
0   start of line, column 1
^   first non-blank character
$   end of line
gg  top of file
G   bottom of file
42G go to line 42
```

Practice line:

```text
        indentation starts here, but column 1 is before the spaces
```

Try:

```vim
0       go to absolute start
^       go to first non-blank character
$       go to end
```

---

## 5. Search motions

```text
/text   search forward
?text   search backward
n       next match
N       previous match
*       search word under cursor forward
#       search word under cursor backward
```

Practice words:

```text
apple banana apple cherry banana apple cherry
```

Try:

```vim
/apple
n
N
```

---

## 6. Character find motions

```text
f<char>   find next char on line
F<char>   find previous char on line
t<char>   move until before next char
T<char>   move until after previous char
;         repeat last find
,         repeat last find backward
```

Practice line:

```text
function call(one, two, three, four)
```

Try:

```vim
f(
f,
;
,
t)
```

---

## 7. Operators + motions

Vim commands often combine like this:

```text
operator + motion
```

Common operators:

```text
d = delete
c = change/delete then insert
y = yank/copy
```

Examples:

```vim
dw      delete word
cw      change word
yw      yank word
d$      delete to end of line
c$      change to end of line
d3w     delete 3 words
```

With your capital WASD movement layer:

```vim
dS      delete current line plus line below, because S acts like j
dW      delete current line plus line above, because W acts like k
```

Be careful: capital `W/A/S/D` are motions now.

---

## 8. Text objects

Text objects are extremely useful.

```text
iw   inner word
aw   around word
i"   inside quotes
a"   around quotes
i)   inside parentheses
a)   around parentheses
i}   inside braces
a}   around braces
```

Examples:

```vim
ciw     change inner word
diw     delete inner word
yi"     yank inside quotes
da)     delete around parentheses
ci}     change inside braces
```

Practice:

```text
const message = "hello from inside quotes";
call(first, second, third);
if (ready) { doSomethingHere(); }
```

---

## 9. Daily drill: 5 minutes

1. Open this file.
2. Move only with `W/A/S/D`, `hjkl`, word motions, search, and counts.
3. Do not use arrow keys.
4. Practice:

```vim
10S
10W
5D
5A
w w b e
/text
n N
f, ; ,
ciw
ci"
```

5. Save with:

```vim
<Space>w
```

---

## 10. Your most important beginner motions

Memorize these first:

```text
W/A/S/D     your movement layer
h/j/k/l     classic movement backup
number+key  repeat motion, like 5S or 3w
w b e       word movement
0 ^ $       line movement
gg G        file top/bottom
/ ? n N     search
f F t T     find on current line
d c y       delete/change/yank operators
ciw ci"     change inside word/quotes
```

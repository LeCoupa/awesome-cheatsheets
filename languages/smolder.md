# Smolder

## Summary

- Introduction
  - [Hello World](#hello-world)
  - [Smolder CLI Commands](#smolder-cli-commands)
- Basic
  - [Basic Types](#basic-types)
  - [Variables and Constants](#variables-and-constants)
  - [Operators](#operators)
  - [Strings](#strings)
  - [Conditional Statements](#conditional-statements)
  - [Loops](#loops)
  - [Functions](#functions)
- Advanced
  - [Lists and Maps](#lists-and-maps)
  - [Structs and Methods](#structs-and-methods)
  - [Enums and Match](#enums-and-match)
  - [Pointers and Memory](#pointers-and-memory)
  - [Threads](#threads)
- Standard Library
  - [Input, Files and Folders](#input-files-and-folders)
  - [Math, Time and Games](#math-time-and-games)
  - [Calling DLLs](#calling-dlls)

## Hello World

```smolder
main :: fn() {
    print("Hello, world!")
}
```

Smolder compiles a `.smd` file straight into a small Windows `.exe`
(hello world is 1 KB). No semicolons, no header files.

[Return to Summary](#summary)

<hr/>

## Smolder CLI Commands

```bash
smolder run game.smd             # build and run
smolder game.smd                 # build game.exe
smolder game.smd -o out.exe      # pick the name
smolder --window game.smd        # no console window
smolder --speed game.smd         # optimized build with LLVM (Smolder Speed)
smolder run --profile game.smd   # where does the time go?
smolder --version
```

[Return to Summary](#summary)

<hr/>

## Basic Types

| Type | Meaning |
|------|---------|
| `int` | 64-bit signed integer (`i64` is the same) |
| `i8` `i16` `i32` | smaller signed integers |
| `u8` `u16` `u32` | unsigned integers |
| `f64` | 64-bit decimal number (`2.5`, `1.5e3`) |
| `f32` | 32-bit decimal number |
| `bool` | `true` or `false` |
| `str` | text, UTF-8 |
| `[]T` | list (grows) |
| `[N]T` | array of N items |
| `map[K]V` | hash map |
| `^T` | pointer |
| `fn(int) -> int` | function value |

[Return to Summary](#summary)

<hr/>

## Variables and Constants

```smolder
var hp = 100                 // the type is worked out: int
var speed: f64 = 2.5         // or written
let name = "Hero"            // let is the same as var
var x, y = 3, 4              // several at once
MAX_HP :: 100                // a constant, at the top of a file
var score = 0                // a global, at the top of a file
```

[Return to Summary](#summary)

<hr/>

## Operators

| Operators | Meaning |
|-----------|---------|
| `+ - * / %` | math (`/` on ints rounds toward zero) |
| `== != < <= > >=` | comparisons |
| `&& \|\| !` | and, or, not |
| `& \| ~ << >>` | bits: and, or, xor, shifts |
| `~x` | bitwise not |
| `= += -= *= /= %= &= \|= ~= <<= >>=` | assignment |

```smolder
var mask = 0b1111_0000       // binary; 0xF0 is hex
var big = 1_000_000
```

[Return to Summary](#summary)

<hr/>

## Strings

```smolder
var who = "world"
print("Hello, {who}! {2 + 3}")       // values go inside {}
var full = "Ada" + " " + "Byron"     // + joins strings

full.len                              // 9 (bytes)
full[0]                               // 'A' as a number
full.slice(0, 3)                      // "Ada"
"a,b".split(",")                      // ["a", "b"]
"  hi  ".trim()                       // "hi"
"42".to_int()                         // 42 (0 if not a number)
"2.5".to_f64()                        // 2.5
"x".starts_with("x")                  // true
char(65)                              // "A"
```

[Return to Summary](#summary)

<hr/>

## Conditional Statements

```smolder
if hp <= 0 {
    print("game over")
} else if hp < 20 {
    print("low")
} else {
    print("fine")
}

var label = if hp > 50 { "fine" } else { "hurt" }   // if gives a value

match command {                       // match on ints, strings, enums
    "quit" => exit(0)
    "help" => print("type quit")
    else => print("?")
}
```

[Return to Summary](#summary)

<hr/>

## Loops

```smolder
for i in 0..10 { }           // 0 to 9
for i in 0..=10 { }          // 0 to 10
for x in list { }            // each item
for x, i in list { }         // item and index
for k, v in ages { }         // a map's keys and values

while hp > 0 {
    hp -= 1
}

outer: for y in 0..10 {
    for x in 0..10 {
        if x == y { continue outer }
        if y == 9 { break outer }
    }
}
```

[Return to Summary](#summary)

<hr/>

## Functions

```smolder
add :: fn(a: int, b: int) -> int {
    return a + b
}

square :: fn(x: int) -> int { x * x }      // the last value is the result

div_mod :: fn(a: int, b: int) -> (int, int) {
    return a / b, a % b                     // several results
}
var q, r = div_mod(7, 2)

first :: fn<T>(list: []T) -> T { list[0] }  // generic

apply :: fn(f: fn(int) -> int, x: int) -> int { f(x) }
var n = 3
print(apply(fn(x: int) { x + n }, 4))      // 7: a fn written inline

defer print("bye")                          // runs at the end of the block
```

[Return to Summary](#summary)

<hr/>

## Lists and Maps

```smolder
var nums = [3, 1, 2]
var empty: []int
nums.add(4)
nums.insert(0, 9)
nums.remove(1)              // by index
var last = nums.pop()
nums.sort()
nums.len
nums.clear()
free(nums)                  // give the memory back

var grid: [10]int           // a fixed array

var ages: map[str]int
ages["ada"] = 36
ages["ada"] += 1
ages.has("ada")             // true
ages.remove("ada")
ages.len
```

A bad index stops the program with `file:line:col: error: index 5 is
outside the list (length 3)`.

[Return to Summary](#summary)

<hr/>

## Structs and Methods

```smolder
Vec2 :: struct {
    x = 0.0
    y = 0.0
}

Player :: struct {
    name = "Hero"           // defaults
    hp = 100
    pos = Vec2{ y = 1.0 }
    items: []str
}

Player.heal :: fn(self: ^Player, n: int) {
    self.hp += n
}

var p = Player{ name = "Ada" }
p.heal(5)
var q: Player               // all defaults
var copy = p                // structs are values: this copies
```

[Return to Summary](#summary)

<hr/>

## Enums and Match

```smolder
State :: enum { Idle, Walk, Jump }
var s = State.Idle

Shape :: enum {
    Circle(radius: f64)
    Rect(w: f64, h: f64)
    Empty
}

area :: fn(s: Shape) -> f64 {
    match s {                           // every case must be covered
        .Circle(r) => PI * r * r
        .Rect(w, h) => w * h
        .Empty => 0.0
    }
}
```

[Return to Summary](#summary)

<hr/>

## Pointers and Memory

```smolder
Node :: struct {
    value = 0
    next: ^Node             // starts as nil
}

var a = new(Node)           // on the heap, with its defaults
var b = new(Node{ value = 5 })
a.next = b                  // fields work through the pointer
var n = new(int)
n^ = 7                      // p^ is the value itself
bump :: fn(x: ^int) { x^ += 1 }
var count = 0
bump(&count)                // & gives a pointer to a variable
free(a)                     // a becomes nil
```

No garbage collector. Using a nil pointer stops the program with a
clear error. The compiler stops a pointer to a list item being used
after the list may have grown.

[Return to Summary](#summary)

<hr/>

## Threads

```smolder
var t = thread(fn() {
    load_level()
})
t.wait()

parallel_for(balls.len, fn(i: int) {    // split a loop over every core
    balls[i].step(dt)
})

var l = new_lock()
l.lock()
score += 1
l.unlock()

print(cores())
```

[Return to Summary](#summary)

<hr/>

## Input, Files and Folders

```smolder
write("Your name? ")
var name = read_line()
input_ended()                           // true at the end of input
args()                                  // command line words

write_file("save.txt", "level 3\n")     // true if it worked
append_file("save.txt", "score 40\n")
var text = read_file("save.txt")        // "" if it cannot be read
let data, ok = try_read_file("save.txt")  // ok is false if it is missing
file_exists("save.txt")
delete_file("save.txt")

make_dir("saves/slot1")                 // makes missing folders too
list_dir("saves")                       // sorted names
is_dir("saves")
is_file("save.txt")
remove_dir("saves/slot1")
```

[Return to Summary](#summary)

<hr/>

## Math, Time and Games

```smolder
sqrt(2.0)   floor(2.7)   ceil(2.1)   round(2.5)   abs(-3)
sin(x)      cos(x)       PI
min(a, b)   max(a, b)    clamp(x, 0, 10)
random(1, 6)             random_f64()
int(3.7)                 f64(3)

time_ms()                // milliseconds since start
sleep(16)

var x = 10
while frame(30) {        // 30 frames a second; Escape ends it
    if key_down("left") { x -= 1 }
    if key_pressed("space") { color("red") }
    draw(x, 5, "@")      // column, row, any value
    draw(0, 0, "frame {frame_count()}, took {frame_ms()} ms")
}
```

[Return to Summary](#summary)

<hr/>

## Calling DLLs

```smolder
MessageBox :: extern "USER32.dll" "MessageBoxA" fn(w: i64, text: str, title: str, kind: u32) -> i32

Color :: extern struct {        // C layout
    r: u8
    g: u8
    b: u8
    a: u8
}

main :: fn() {
    MessageBox(0, "Hello", "Smolder", 0)
}
```

[Return to Summary](#summary)

<hr/>

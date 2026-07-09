// --- 70S WAVES PALETTE --- [GEMINI from a pallette photo input]
#let retroCream = rgb("F5EBE1") // The background color
#let retroNavy  = rgb("112952") // The darkest blue
#let retroTeal  = rgb("297A8E") // The middle blue
#let retroAqua  = rgb("65A6A9") // The light dusty blue
#let retroGold  = rgb("F6D07A") // The warm yellow stripe
#let retroPeach = rgb("EE8E53") // The light orange stripe
#let retroRust  = rgb("E33C24") // The dark red/orange stripe

#let cream  = retroCream
#let navy   = retroNavy
#let teal   = retroTeal
#let aqua   = retroAqua
#let gold   = retroGold
#let peach  = retroPeach
#let rust   = retroRust
#let purple = rgb("#8341b2")

#let tCream(x)    = text(fill: cream)[#x]
#let tNavy(x)     = text(fill: navy)[#x]

#let tTeal(x)     = text(fill: teal)[#x]
#let tAqua(x)     = text(fill: aqua)[#x]
#let tGold(x)     = text(fill: gold)[#x]
#let tPeach(x)    = text(fill: peach)[#x]
#let tRust(x)     = text(fill: rust)[#x]
#let tPurple(x)   = text(fill: purple)[#x]
#let tColor(c, x) = text(fill: c)[#x]






#set page(
  margin: (
    x: 1.5cm,     // Left and Right
    y: 1.5cm      // Top and Bottom
  ),
)

#let key1(x)      = text(fill: teal,   weight: 900, font: "CMU Serif Extra", spacing: 50%)[#underline[#x]]
#let key2(x)      = text(fill: purple, weight: 900, font: "CMU Serif Extra", spacing: 50%)[#underline[#x]]

#let big(body)    = text(size: 1.1em, body)
#let big2(body)   = text(size: 1.2em, body)
#let big3(body)   = text(size: 1.3em, body)
#let big4(body)   = text(size: 1.4em, body)
#let nCr(n, r)    = $big(attach(C, tl: #n, br: #r))$

#let ltr(..eqs) = {         // Left to Right
  // .pos() gets the positional arguments as an array
  eqs.pos().join($ wide $)
}

#let REY_Counting_1(top: (), bot: ()) = context {

  let n = calc.max(top.len(), bot.len())

  // 1. Fix if #top != #bottom
  let topRow = top + (none,) * (n - top.len())
  let botRow = bot + (none,) * (n - bot.len())

  // 2. Convert to text if input is integer
  topRow = topRow.map(it => if type(it) == int [#it] else {it})
  botRow = botRow.map(it => if type(it) == int [#it] else {it})

  // 3. Pre-process items to handle 'none'
  topRow = topRow.map(it => if it == none {[]} else {it})
  botRow = botRow.map(it => if it == none {[]} else {it})
  
  // 4. Calculate the width for each column dynamically
  let col_widths = range(n).map(i => {
    let w_top = measure(topRow.at(i)).width
    let w_bot = measure(botRow.at(i)).width
    calc.max(w_top, w_bot, 12pt) + 4pt 
  })

  box(grid(
    columns: col_widths,
    column-gutter: 5pt,
    row-gutter: 2pt,
    align: center + horizon,
    
    // Row 1: Top
    ..range(n).map(i => topRow.at(i)),
    
    // Row 2: Lines
    ..range(n).map(i => line(length: col_widths.at(i))),
    
    // Row 3: Bottom
    ..range(n).map(i => botRow.at(i))
  ))
}











Q1. In a class, there are 27 boys and 14 girls. 
The teacher wants to #key1[select] 1 boy and 1 girl to represent the class for a function.
In how many ways can the teacher make this selection?

$ nCr(27, 1) dot nCr(14, 1) $



Q2. (i) How many numbers are there between 99 and 1000 having 7 in the unit's place?
$
  #REY_Counting_1(
    top: (none, none, 7),
    bot: (9, 10, none)
  )
$

Q2. (ii) How many numbers are there between 99 and 1000 having #key1[at least one] of their
digits 7?

$
  // In typst, "&" alignment works like, 1st alignment is left-aligned, 2nd: right-aligned, 3rd: left-aligned, and so on.... alternating-pattern....
  #key1[at least one] &=> exists x thick         && P(x) \
  #key1[invalid]      &=> forall x thick med not && P(x) \
  #key1[invalid]      &=> forall x thick med     && "no digit is 7" \
$
#v(1em)
$
  ltr(
    "Total" = #REY_Counting_1(
      top: (none, none, none),
      bot: (9, 10, 10)
    ) = 900,,,
    "Invalid" = #REY_Counting_1(
      top: (none, none, none),
      bot: (8, 9, 9)
    ) = 648,
  )
$
#v(5em)








Q3. (0) In how many ways can 5 children be #key1[arranged]? $wide "ans:" => 5!$

Q3. (i) In how many ways can 5 children be #key1[arranged] such that two particular children of them are #key2[always together]?
$
  "These are our objects" -> #REY_Counting_1(
    top: ([AB], [C], [D], [E]),
    bot: ()
  ) -> 4 "Objects"
$
$ "ans:" => #key1[arrange(4 obj)] dot "arrange(AB)" => 4! dot 2! $

Q3. (0) In how many ways can 5 children be #key1[arranged] such that  two particular children of them are #key2[never together]?
$ 
  "ans:" &==> "total"  &&- "invalid" \ 
         &==> "Q3.(0)" &&- "Q3.(i)" 
$
#v(4em)







Q4.#key1[Arrange]  #v(0.5em)

#box(inset: (left: 1em))[
  a. *triangle* $=> 8! wide$        *carrier* $=> big4(7!/3!) wide$      *mississippi* $=> big4(11!/(4! dot 4! dot 2!)) wide$ 
  #v(0.5em)

  b. *betterment*, so that vowels stay together $--> #REY_Counting_1(top: ([eee], [b], [t], [t], [r], [m], [n], [t])) ==> big4(8!/3!) dot big4(3!/3!)$
  #v(0.5em)

  c. *endeavour*, so that not all the vowels are together. $-->$ invalid = (b) "all vowels stay together"
  #v(0.5em)

  d. *triangle*, so that no vowels are together. $-->$ \_T\_R\_N\_G\_L\_ $==> nCr(6, 3) dot "arrange(TRNGL)" dot "arrange(iae)"$
  #v(0.5em)

  e. *intermediate*, such that no two vowels come together $==> "(d)" ==> nCr(7, 6) dot big4(6!/(3! dot 2!)) dot big4(6!/2!)$
]

#v(4em)













#pagebreak()

Q5. In how many ways 3 mathematics books, 4 history books, 3 chemistry books and 2
biology books can be #key1[arranged] on a shelf so that all books of the same subjects are
together.
$ 4! ("for 4 subjects") dot 3! "(maths)" dot 4! "(h)" dot 3! dot 2! $

#v(2em)

Q6. A student has to answer 10 questions, #key1[choosing] at least 4 from each of Parts A and B. If
there are 6 questions in Part A and 7 in Part B, in how many ways can the student
#key1[choose] 10 questions?

$ "choose" ==> nCr(n, r) $

#v(2em)

Q7. Three married couples are to be seated in a row having six seats in a cinema hall. If
spouses are to be seated next to each other, #key1[in how many ways can they be seated]?

$ "well, gotta make all of them sit..." $
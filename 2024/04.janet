(use judge)

(def test-input ```
MMMSXXMASM
MSAMXMSMSA
AMXSXMAAMM
MSAMASMSMX
XMASAMXAMM
XXAMMXXAMA
SMSMSASXSS
SAXAMASAAA
MAMMMXMMMM
MXMXAXMASX
```)

(defn parse [input]
  (peg/match
    ~{:main (some (* :line (any "\n")))
      :line (group (some :letter))
      :letter (<- (set "XMAS"))}
    input))

(defn rotate45 [data]
  data)

(test
  (rotate45
    [[:a :b :c]
     [:d :e :f]
     [:g :h :j]])
  [[:a]
   [:d :b]
   [:g :e :c]
   [:h :f]
   [:j]])

(test
  (rotate45
    [[:a]
     [:d :b]
     [:g :e :c]
     [:h :f]
     [:j]])
  [[:g :d :a]
   [:h :e :b]
   [:j :f :c]])

(defn is-match [str]
  (or (= str "XMAS") (= str "SAMX")))

(defn solve-1 [input]
  (def parsed (parse input))
  (def leny (length parsed))
  (def lenx (length (0 parsed)))

  (def matches @[])

  (for y 0 leny
    (for x 0 lenx
      0))

  (length matches))

(test (solve-1 test-input) 18)

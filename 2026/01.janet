(use judge)

(def test-input ```
57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76
```)

(defn parse [input]
  (peg/match
    '(some (* (number :d+) :s*))
    input))

(test (parse "57\n55\n76\n") @[57 55 76])

(defn by-freq-asc [ns]
  (->>
    (frequencies ns)
    pairs
    (sorted-by last)
    (map first)))

(test (take 3 (reverse (by-freq-asc (parse test-input)))) [57 43 76])

(defn solve-1 [ns]
  (->>
    (by-freq-asc ns)
    reverse
    (take 3)
    (apply *)))

(test (solve-1 (parse test-input)) 186276)

(defn solve-2 [ns]
  (->>
    (by-freq-asc ns)
    (take 3)
    (apply *)))

(test (solve-2 (parse test-input)) 193050)

(defn main [&]
  (->>
    (file/read stdin :all)
    parse
    (|{:p1 (solve-1 $) :p2 (solve-2 $)})
    pp))

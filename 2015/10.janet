(use judge)

(def digits-peg (peg/compile '(any (number :d))))

(defn digits [n]
  (peg/match digits-peg (string n)))

(test (digits 111221) @[1 1 1 2 2 1])

(defn take-turns [start &opt turns]
  (default turns 1)
  (def next-turns (- turns 1))

  (def next @[])

  (var current nil)
  (var count 0)

  (each d start
    (if (= current d)
      (++ count)
      (do
        (when current (array/push next count current))
        (set count 1)
        (set current d))))

  (array/push next count current)

  (if (zero? next-turns)
    next
    (take-turns next next-turns)))

(test (take-turns (digits 1)) @[1 1])
(test (take-turns (digits 11)) @[2 1])
(test (take-turns (digits 21)) @[1 2 1 1])
(test (take-turns (digits 1211)) @[1 1 1 2 2 1])
(test (take-turns (digits 111221)) @[3 1 2 2 1 1])
(test (take-turns (digits 1) 5) @[3 1 2 2 1 1])

(defn main [&]
  (let [input (file/read stdin :all)
        start (digits (string/trim input))
        p1 (take-turns start 40)
        p2 (take-turns p1 (- 50 40))]
    (pp {:p1 (length p1) :p2 (length p2)})))

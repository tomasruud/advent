(use judge)

(defn is-straight? [[a b c]]
  (and
    (= (+ 1 a) b)
    (= (+ 2 a) c)))

(test (is-straight? "abc") true)

(def password-peg
  (peg/compile ~{:main (* (look :chars) (look (thru :pairs)) (thru :straight))
                 :chars (8 :char)

                 :pairs (* ':pair (thru (if-not (backmatch) :pair)))
                 :pair (* ':char (backmatch))

                 :straight (cmt '(3 :char) ,is-straight?)

                 :char (if-not (set "iol") (range "az"))}))

(defn valid-password? [v]
  (not (nil? (peg/match password-peg v))))

(test (valid-password? "hijklmmn") false)
(test (valid-password? "abbceffg") false)
(test (valid-password? "abbcegjk") false)
(test (valid-password? "abcdffaa") true)
(test (valid-password? "ghjaabcc") true)
(test (valid-password? "hxbxwxba") false)
(test (valid-password? "ghjbabcc") false)

(def a (chr "a"))
(def z (chr "z"))

(defn increment [str]
  (defn do-inc [[end & rest]]
    (def next (inc end))

(pp rest)
    (if (<= next z)
      (buffer next rest)
      (buffer a (do-inc rest))))

  (reverse (do-inc (reverse str))))

(test (increment @"a") @"b")
(test (increment @"y") @"z")
(test (increment @"z") @"aa")
(test (increment @"zy") @"zz")
(test (increment @"zz") @"aaa")

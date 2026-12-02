(ns day1
  (:require [clojure.java.io :as io]
            [clojure.string :as str]))

(defn read-input [key day]
  (->> (str "day" day "/" key ".txt")
       io/resource
       slurp
       str/split-lines
       (mapv parse-long)))

(defn solve [order ints]
  (->> (frequencies ints)
       (sort-by val order)
       (take 3)
       (map key)
       (reduce * 1)))

(comment
  (+ 1 6)
  (solve > (read-input "sample" 1))
  (solve > (read-input "input" 1))
  (solve < (read-input "sample" 1))
  (solve < (read-input "input" 1)))

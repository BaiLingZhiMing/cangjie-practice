import std.collection.*

var best: Int64 = 0
var waysCnt: Int64 = 0

struct WString {
    let runes: Array<Rune>
    let size: Int64

    WString(text: String) {
        runes = text.toRuneArray()
        size = runes.size
    }

    operator func [](range: Range<Int64>): String {
        return String(runes[range])
    }

    operator func [](index: Int64): Rune {
        return runes[index]
    }
}

func search(pos: Int64, used: ArrayList<String>, matches: Array<ArrayList<(Int64, String)>>, n: Int64): Unit {
    if (pos == n) {
        let c = used.size
        if (c < best) {
            best = c
            waysCnt = 1
        } else if (c == best) {
            waysCnt += 1
        }
        return
    }
    if (used.size > best) {
        return
    }
    for (m in matches[pos]) {
        let end = m[0]
        let w = m[1]
        if (used.contains(w)) {
            search(end, used, matches, n)
        } else {
            var nu = ArrayList<String>()
            for (x in used) {
                nu.add(x)
            }
            nu.add(w)
            search(end, nu, matches, n)
        }
    }
}

func solve(verse: String, words: Array<String>): Int64 {
    let v = WString(verse)
    let n = v.size

    var matches = Array<ArrayList<(Int64, String)>>(n + 1, repeat: ArrayList<(Int64, String)>())
    for (i in 0..=n) {
        matches[i] = ArrayList<(Int64, String)>()
    }
    for (pos in 0..n) {
        for (w in words) {
            let wl = w.toRuneArray().size
            if (wl > 0 && pos + wl <= n) {
                if (v[pos..pos + wl] == w) {
                    matches[pos].add((pos + wl, w))
                }
            }
        }
    }

    // 词表里重复的词只保留一份，避免同一种组合被重复计数
    for (i in 0..n) {
        var uniq = ArrayList<(Int64, String)>()
        for (m in matches[i]) {
            var found = false
            for (u in uniq) {
                if (u[1] == m[1] && u[0] == m[0]) {
                    found = true
                }
            }
            if (!found) {
                uniq.add(m)
            }
        }
        matches[i] = uniq
    }

    best = n + 1
    waysCnt = 0
    search(0, ArrayList<String>(), matches, n)

    if (best > n) {
        return 0
    }
    return waysCnt
}

main() {
    let w1 = ["荷花", "荷池", "却", "是荷池", "却是", "雨露", "跳雨", "是"]
    println("样例1（期望2）: ${solve("却是荷池跳雨", w1)}")
    let w2 = ["青", "山", "楼", "人", "山外", "楼外", "外", "青山"]
    println("样例2（期望4）: ${solve("山外青山楼外楼", w2)}")
    let w3 = ["云", "月", "千里路", "八千", "路", "三万里", "和"]
    println("样例3（期望0）: ${solve("八千里路云和月", w3)}")
    let w4 = ["荷", "荷", "池"]
    println("重复词（期望2）: ${solve("荷池", w4)}")
}

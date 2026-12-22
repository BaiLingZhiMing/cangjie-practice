import std.collection.*

func solve(verse: String, words: Array<String>): Int64 {
    let v = WString(verse)
    let n = v.size

    var dict = HashSet<String>()
    for (w in words) {
        dict.add(w)
    }

    let INF: Int64 = 100000
    var dp = Array<Int64>(n + 1, repeat: INF)
    var ways = Array<Int64>(n + 1, repeat: 0)
    dp[0] = 0
    ways[0] = 1

    for (i in 1..=n) {
        for (j in 0..i) {
            if (dp[j] < INF && dict.contains(v[j..i])) {
                let cand = dp[j] + 1
                if (cand < dp[i]) {
                    dp[i] = cand
                    ways[i] = ways[j]
                } else if (cand == dp[i]) {
                    ways[i] += ways[j]
                }
            }
        }
    }

    if (dp[n] >= INF) {
        return 0
    }
    return ways[n]
}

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

main() {
    // 按题面解释反推的词表：含 却、是荷池
    let wa = ["荷花", "荷池", "却", "是荷池", "却是", "雨露", "跳雨", "是"]
    println("解释版词表（期望2）: ${solve("却是荷池跳雨", wa)}")

    // 原样词表（含 却是荷池，不含 却）
    let wb = ["荷花", "荷池", "却是荷池", "却是", "雨露", "跳雨", "是"]
    println("原样词表（期望1）: ${solve("却是荷池跳雨", wb)}")

    let wc = ["x", "y"]
    println("拼不出（期望0）: ${solve("abc", wc)}")
}

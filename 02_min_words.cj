import std.collection.*
import std.convert.*

main() {
    var lines = ArrayList<String>()
    try {
        while (true) {
            let line = readln()
            let s = line.trimAscii()
            if (s.size == 0) {
                break
            }
            lines.add(s)
        }
    } catch (e: Exception) {
    }

    if (lines.size < 2) {
        println(0)
        return
    }

    let verse = lines[0]
    let words = lines[1].split(",")

    var dict = HashSet<String>()
    for (w in words) {
        dict.add(w.trimAscii())
    }

    let v = verse.toRuneArray()
    let n = v.size
    let INF: Int64 = 100000
    var dp = Array<Int64>(n + 1, repeat: INF)
    dp[0] = 0

    for (i in 1..=n) {
        for (j in 0..i) {
            if (dp[j] < INF) {
                let piece = String(v[j..i])
                if (dict.contains(piece)) {
                    if (dp[j] + 1 < dp[i]) {
                        dp[i] = dp[j] + 1
                    }
                }
            }
        }
    }

    if (dp[n] >= INF) {
        println(0)
    } else {
        println(dp[n])
    }
}

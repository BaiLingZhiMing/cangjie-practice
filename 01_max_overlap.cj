import std.collection.*
import std.convert.*
import std.sort.*

main() {
    var begin = ArrayList<Int64>()
    var end = ArrayList<Int64>()

    try {
        while (true) {
            let line = readln()
            let s = line.trimAscii()
            if (s.size == 0) {
                break
            }
            let p = s.split(",")
            let a = Int64.parse(p[0].trimAscii())
            let b = Int64.parse(p[1].trimAscii())
            if (a < b) {
                begin.add(a)
                end.add(b)
            }
        }
    } catch (e: Exception) {
    }

    let bs = begin.toArray()
    let es = end.toArray()
    sort(bs, by: {x: Int64, y: Int64 => x.compare(y)})
    sort(es, by: {x: Int64, y: Int64 => x.compare(y)})

    var rooms: Int64 = 0
    var ans: Int64 = 0
    var i: Int64 = 0
    var j: Int64 = 0
    let n = bs.size
    while (i < n) {
        if (bs[i] < es[j]) {
            rooms += 1
            if (rooms > ans) {
                ans = rooms
            }
            i += 1
        } else {
            rooms -= 1
            j += 1
        }
    }
    println(ans)
}

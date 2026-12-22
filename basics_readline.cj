import std.collection.*
import std.convert.*

main() {
    var events = ArrayList<(Int64, Int64)>()
    try {
        while (true) {
            let line = readln()
            if (line.size == 0) {
                break
            }
            let s = line.trimAscii()
            let p = s.split(",")
            if (p.size != 2) {
                continue
            }
            let start = Int64.parse(p[0].trimAscii())
            let end = Int64.parse(p[1].trimAscii())
            events.add((start, end))
            println("start=${start} end=${end}")
        }
    } catch (e: Exception) {
    }
}

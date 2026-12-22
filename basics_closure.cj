func makeAdderNested(n: Int64): (Int64) -> Int64 {
    func add(x: Int64): Int64 {
        x + n
    }
    return add
}

func makeAdderClosure(n: Int64): (Int64) -> Int64 {
    return { x: Int64 => x + n }
}

// 嵌套函数直接改外层可变变量
func test1(): Int64 {
    var c = 0
    func add1(): Int64 {
        c += 1
        c
    }
    add1()
    add1()
    add1()
}

main() {
    let f = makeAdderNested(10)
    println("nested returned -> ${f(5)}")
    let g = makeAdderClosure(10)
    println("closure returned -> ${g(5)}")
    println("nested mutating outer var -> ${test1()}")
}

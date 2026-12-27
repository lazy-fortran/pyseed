from host import get_byte, put_byte, put_error_byte, stop

SIZE = 100

line = bytearray(20)
numbers = [0] * SIZE


def put_number(n: int) -> None:
    m = n
    if m < 0:
        put_byte(ord("-"))
        m = -m
    if m > 9:
        put_number(m // 10)
    put_byte(ord("0") + m % 10)


def put_text(text: bytes) -> None:
    for i in range(len(text)):
        put_byte(text[i])


def total(a: list[int]) -> int:
    s = 0
    for i in range(len(a)):
        s = s + a[i]
    return s


def main() -> None:
    length = 0
    b = get_byte()
    while b >= 0 and b != 10:
        line[length] = b
        length = length + 1
        b = get_byte()
    for i in range(length):
        for j in range(i + 1, length):
            if line[j] < line[i]:
                before = line[i]
                line[i] = line[j]
                line[j] = before
    for i in range(length):
        put_byte(line[i])
    for i in range(SIZE):
        numbers[i] = i * i - 50
    put_byte(32)
    put_number(total(numbers))
    put_byte(32)
    put_number(-7 // 2)
    put_number(-7 % 3)
    if length == 0:
        put_text(b"empty")
    elif length == 7:
        put_text(b" seven ")
    else:
        put_text(b"other")
    put_byte(10)
    stop(0)


main()

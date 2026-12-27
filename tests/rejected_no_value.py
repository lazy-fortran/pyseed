from host import get_byte, put_byte, put_error_byte, stop


def main() -> None:
    if get_byte() < 0:
        a = 1
    put_byte(a)


main()

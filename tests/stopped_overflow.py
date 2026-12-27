from host import get_byte, put_byte, put_error_byte, stop


def main() -> None:
    put_byte(2000000000 + get_byte() + 2000000000)


main()

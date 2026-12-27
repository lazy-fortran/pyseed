from host import get_byte, put_byte, put_error_byte, stop

a = [0] * 4


def main() -> None:
    put_byte(a[get_byte() + 5])


main()

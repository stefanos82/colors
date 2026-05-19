# Special thanks to article https://realpython.com/python-constants/
class ConstantsNamespace:
    __slots__ = ()
    FOREGROUND = 38
    BACKGROUND = 48
    START = 0
    END = 255


def color_range(start, end, anyground):
    resetdefault = "\x1b[0m"
    resetwithspace = f"{resetdefault} "

    resetoutput = resetwithspace
    for color in range(start, end+1):
        if color % 16 == 0:
            print()

        if color == end:
            resetoutput = resetdefault

        print("\x1b[%d;5;%dm%3d%s" % (anyground, color, color, resetoutput), end='')


def main():
    constants = ConstantsNamespace()
    print(f"\x1b[1;39m{constants.START} to {constants.END} Colors (FOREGROUND)\x1b[22;0m")
    color_range(constants.START, constants.END, constants.FOREGROUND)
    print("\n")
    print(f"\x1b[1;39m{constants.START} to {constants.END} Colors (BACKGROUND)\x1b[22;0m")
    color_range(constants.START, constants.END, constants.BACKGROUND)
    print("\n")

if __name__ == '__main__':
    main()

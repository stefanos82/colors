module colors;
import std::io;

fn void color_range(int start, int end, int anyground)
{
    var $resetdefault = "\x1b[0m";
    String resetwithspace = @sprintf("%s ", $resetdefault);

    String resetoutput = resetwithspace;

    for (int color = start; color <= end; color++) {
        if (color % 16 == 0) io::printn();

        if (color == end) resetoutput = $resetdefault;

        io::printf("\x1b[%d;5;%dm%3d%s", anyground, color, color, resetoutput);
    }
}

fn void main()
{
    const FOREGROUND = 38;
    const BACKGROUND = 48;

    const COLOR_BEGIN = 0;
    const COLOR_END   = 255;

    io::printfn("\x1b[1;39m%d to %d Colors (FOREGROUND)\x1b[22;0m", COLOR_BEGIN, COLOR_END);
    color_range(COLOR_BEGIN, COLOR_END, FOREGROUND);
    io::printn("\n");

    io::printfn("\x1b[1;39m%d to %d Colors (BACKGROUND)\x1b[22;0m", COLOR_BEGIN, COLOR_END);
    color_range(COLOR_BEGIN, COLOR_END, BACKGROUND);
    io::printn("\n");
}

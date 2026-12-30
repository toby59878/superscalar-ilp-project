int low_ilp(int a, int b, int c, int d, int e, int f, int g, int h) {
    int r = a + b;
    r = r * 3 + c;
    r = r + d;
    r = r * 3 + e;
    r = r + f;
    r = r * 3 + g;
    r = r + h;
    r = r * 3 + a;
    return r;
}

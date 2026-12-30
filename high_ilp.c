int high_ilp(int a, int b, int c, int d, int e, int f, int g, int h) {
    int s1 = a + b;
    int s2 = c + d;
    int s3 = e + f;
    int s4 = g + h;
    s1 = s1 * 3 + a;
    s2 = s2 * 3 + c;
    s3 = s3 * 3 + e;
    s4 = s4 * 3 + g;
    return (s1 + s2) + (s3 + s4);
}

// Gerador do cartucho SUBSOLO 9: desenha sprites, cenarios e fases e grava .tic e .lua
using System;
using System.Collections.Generic;
using System.Drawing;
using System.IO;
using System.Text;

public class Cv {
  public const int K = 15; // cor transparente
  public int w, h; public byte[] p;
  public Cv(int w, int h) { this.w = w; this.h = h; p = new byte[w * h]; for (int i = 0; i < p.Length; i++) p[i] = K; }
  public void Set(int x, int y, int c) { if (x >= 0 && y >= 0 && x < w && y < h) p[y * w + x] = (byte)c; }
  public int Get(int x, int y) { return (x >= 0 && y >= 0 && x < w && y < h) ? p[y * w + x] : K; }
  public void Rect(int x, int y, int ww, int hh, int c) { for (int j = 0; j < hh; j++) for (int i = 0; i < ww; i++) Set(x + i, y + j, c); }
  public void H(int x, int y, int n, int c) { Rect(x, y, n, 1, c); }
  public void V(int x, int y, int n, int c) { Rect(x, y, 1, n, c); }
  public void Line(int x0, int y0, int x1, int y1, int c) {
    int n = Math.Max(Math.Abs(x1 - x0), Math.Abs(y1 - y0)); if (n == 0) { Set(x0, y0, c); return; }
    for (int i = 0; i <= n; i++) Set((int)Math.Round(x0 + (x1 - x0) * (double)i / n), (int)Math.Round(y0 + (y1 - y0) * (double)i / n), c);
  }
  public void Art(int x, int y, params string[] r) {
    for (int j = 0; j < r.Length; j++) for (int i = 0; i < r[j].Length; i++) {
      char ch = r[j][i]; if (ch == '.' || ch == ' ') continue; Set(x + i, y + j, Convert.ToInt32(ch.ToString(), 16));
    }
  }
  public void Blit(Cv s, int x, int y) { for (int j = 0; j < s.h; j++) for (int i = 0; i < s.w; i++) { int c = s.Get(i, j); if (c != K) Set(x + i, y + j, c); } }
  static int Shade(double nx, double ny, int[] r) {
    double q = nx * nx + ny * ny; double nz = Math.Sqrt(Math.Max(0, 1 - q));
    double l = -0.30 * nx - 0.72 * ny + 0.62 * nz;
    int n = r.Length; double f = (l + 0.05) / 1.0; int i = (int)Math.Floor(f * n); if (i < 0) i = 0; if (i > n - 1) i = n - 1; return r[i];
  }
  // capsula sombreada; separa das partes ja desenhadas com contorno preto
  public void Cap(double x0, double y0, double r0, double x1, double y1, double r1, int[] ramp, bool sep) {
    for (int pass = sep ? 0 : 1; pass < 2; pass++)
      for (int j = 0; j < h; j++) for (int i = 0; i < w; i++) {
        double px = i + .5, py = j + .5, dx = x1 - x0, dy = y1 - y0, L = dx * dx + dy * dy;
        double t = L == 0 ? 0 : Math.Max(0, Math.Min(1, ((px - x0) * dx + (py - y0) * dy) / L));
        double cx = x0 + dx * t, cy = y0 + dy * t, r = r0 + (r1 - r0) * t, d = Math.Sqrt((px - cx) * (px - cx) + (py - cy) * (py - cy));
        if (pass == 0) { if (d <= r + .95 && Get(i, j) != K) Set(i, j, 0); }
        else if (d <= r) Set(i, j, Shade((px - cx) / r, (py - cy) / r, ramp));
      }
  }
  public void Ell(double cx, double cy, double rx, double ry, int[] ramp) {
    for (int j = 0; j < h; j++) for (int i = 0; i < w; i++) {
      double nx = (i + .5 - cx) / rx, ny = (j + .5 - cy) / ry; if (nx * nx + ny * ny <= 1) Set(i, j, Shade(nx, ny, ramp));
    }
  }
  public void Outline() {
    var o = (byte[])p.Clone();
    for (int j = 0; j < h; j++) for (int i = 0; i < w; i++) if (Get0(o, i, j) == K) {
      if (Ink(o, i - 1, j) || Ink(o, i + 1, j) || Ink(o, i, j - 1) || Ink(o, i, j + 1)) Set(i, j, 0);
    }
  }
  int Get0(byte[] o, int x, int y) { return (x >= 0 && y >= 0 && x < w && y < h) ? o[y * w + x] : K; }
  bool Ink(byte[] o, int x, int y) { int c = Get0(o, x, y); return c != K && c != 0; }
}

public class Ent { public string t; public int x, y, a; }

public class Level {
  public int n, w, part = 1; public string name; public Cv main, far; public int[,] s = new int[260, 34]; // 1 solido 2 plataforma 5 esteira
  public List<Ent> e = new List<Ent>(); public List<int[]> cps = new List<int[]>(), pits = new List<int[]>(), water = new List<int[]>(), zones = new List<int[]>(), wind = new List<int[]>(), rides = new List<int[]>();
  public Level(int n, int w, string name) { this.n = n; this.w = w; this.name = name; main = new Cv(240 * 8, 272); far = new Cv(480, 136); Fill(0, 239, 0, 33, 1); }
  public void Fill(int x0, int x1, int y0, int y1, int v) { for (int x = x0; x <= x1; x++) for (int y = y0; y <= y1; y++) if (x >= 0 && x < 240 && y >= 0 && y < 34) s[x, y] = v; }
  public void Room(int x0, int x1, int y0, int y1) { Fill(x0, x1, y0, y1, 0); }
  public void Acid(int x0, int x1, int y0, int y1, int surf) { Fill(x0, x1, y0, y1, 0); pits.Add(new[] { x0, x1, surf }); }
  // vento: colunas x0-x1, linhas y0-y1; fx empurra para os lados, fy sustenta (centesimos de pixel por quadro)
  public void Wind(int x0, int x1, int y0, int y1, int fx, int fy) { wind.Add(new[] { x0, x1, y0, y1, fx, fy }); }
  public void Cp(int x, int y) { cps.Add(new[] { x, y }); }
  public void Plat(int x, int y, int ww) { Fill(x, x + ww - 1, y, y, 2); }
  public void Belt(int x0, int x1, int y) { Fill(x0, x1, y, y, 5); }
  public void E(string t, int x, int y, int a = 0) { e.Add(new Ent { t = t, x = x, y = y, a = a }); }
}

public class Build {
  static int[] FG = { 10, 11, 12 }, BG = { 1, 10, 11 }, DK = { 1, 1, 10 };
  static int[] G4 = { 13, 13, 14, 5 }, G5 = { 13, 14, 14, 5 }; static int[] ST = { 2, 3, 4 }, ST5 = { 2, 3, 4, 5 }, GR = { 13, 14, 5 }, GRD = { 13, 13, 14 }, RD = { 6, 7, 8 };
  static List<string> order = new List<string>(); static Dictionary<string, Cv> spr = new Dictionary<string, Cv>(); static Dictionary<string, int> bossBank = new Dictionary<string, int>();
  static void Add(string n, Cv c) { order.Add(n); spr[n] = c; }
  static void Chefe(int setor, string n, Cv c) { c.Outline(); Add(n, c); bossBank[n] = setor - 1; } // sprite que so existe no banco daquele setor

  // ---------------------------------------------------------------- SPRITES
  static string[] heroTop = {
    "......00000.............",
    "....003445500...........",
    "...02334445550..........",
    "...02334444440..........",
    "...02330000000..........",
    "...0230788995 0.........",
    "...02230000000..........",
    "....022333440...........",
    "...00022222000..........",
    "..03440233334300........",
    ".03445502344443000000...",
    ".0334430234434434445500.",
    ".0233320022333022222000.",
    "..022200788030033000....",
    "...0000222233200000....."
  };
  static string[] sentTop = {
    "......000000............",
    ".....0eee550............",
    "....0deeeee50...........",
    "....0d00000000..........",
    "....0d06778880..........",
    "....0dd0000000..........",
    ".....0dd0e0e0...........",
    "...0000dd0000...........",
    "..0677800ee00000........",
    ".067788800ee677800......",
    ".067778000de00000000000.",
    ".0667700ddd0eeed5e555550",
    "..00000d0dd00ddd0ddddd00",
    "....0e0dd0de0000.0dd0...",
    "....00dddde00....000...."
  };
  static double R(double d) { return d * Math.PI / 180; }
  static void Leg(Cv c, double hx, double hy, double a, double b, double l1, double l2, double r, int[] rp, int boot, int bootHi, bool sep) {
    double kx = hx + Math.Sin(R(a)) * l1, ky = hy + Math.Cos(R(a)) * l1, fx = kx + Math.Sin(R(b)) * l2, fy = ky + Math.Cos(R(b)) * l2;
    c.Cap(hx, hy, r + .35, kx, ky, r, rp, sep); c.Cap(kx, ky, r, fx, fy, r - .25, rp, false);
    c.Set((int)kx, (int)ky, rp[rp.Length - 1]);
    // bota
    int bx = (int)Math.Round(fx - 1.6), by = (int)Math.Round(fy - .6);
    if (by > 21) by = 21;
    if (b < -55) { c.Rect(bx, by - 1, 2, 4, boot); c.Set(bx, by - 1, bootHi); }
    else { c.Rect(bx, by, 4, 2, boot); c.H(bx + 1, by, 3, bootHi); }
  }
  static Cv Man(string[] top, int dy, double[] near, double[] far, double r, int[] rn, int[] rf, int boot, int bootHi, double hipY, double l) {
    var c = new Cv(24, 24); double hx = 8.3;
    Leg(c, hx - 1.0, hipY + dy, far[0], far[1], l, l, r, rf, 0 == boot ? 0 : rf[0], rf[1], false);
    Leg(c, hx + .6, hipY + dy, near[0], near[1], l, l, r, rn, boot, bootHi, true);
    c.Outline(); c.Art(0, dy, top); return c;
  }
  static void Sprites() {
    double[][] run = { new[] { 42.0, 12 }, new[] { 24.0, -8 }, new[] { 0.0, -8 }, new[] { -28.0, -42 }, new[] { -8.0, -85 }, new[] { 44.0, -45 } };
    int[] bob = { 1, 1, 0, 1, 1, 0 };
    Add("h_idle", Man(heroTop, 0, new[] { 14.0, 2 }, new[] { -16.0, -12 }, 1.75, ST, new[] { 2, 2, 3 }, 3, 5, 14.6, 4.2));
    for (int i = 0; i < 6; i++) Add("h_run" + i, Man(heroTop, bob[i] - 1 < 0 ? 0 : bob[i], run[i], run[(i + 3) % 6], 1.75, ST, new[] { 2, 2, 3 }, 3, 5, 14.2, 4.2));
    Add("h_jump", Man(heroTop, 0, new[] { 68.0, -12 }, new[] { 5.0, -50 }, 1.75, ST, new[] { 2, 2, 3 }, 3, 5, 14.6, 4.2));
    Add("h_duck", Man(heroTop, 6, new[] { 88.0, 0 }, new[] { 10.0, -88 }, 1.75, ST, new[] { 2, 2, 3 }, 3, 5, 14.0, 3.4));
    double[][] wk = { new[] { 26.0, 8 }, new[] { 4.0, -6 }, new[] { -22.0, -26 }, new[] { 10.0, -46 } };
    for (int i = 0; i < 4; i++) Add("s_walk" + i, Man(sentTop, i % 2 == 0 ? 1 : 0, wk[i], wk[(i + 2) % 4], 1.25, G5, GRD, 14, 5, 14.4, 4.3));
    Add("s_aim", Man(sentTop, 0, new[] { 20.0, 4 }, new[] { -20.0, -10 }, 1.25, G5, GRD, 14, 5, 14.6, 4.3));

    // rastejador: carapaca blindada com patas
    for (int f = 0; f < 2; f++) {
      var c = new Cv(16, 16); int k = f;
      c.Line(3, 10, 1 + k, 12, 14); c.Line(1 + k, 12, 1 + 2 * k, 15, 14); c.Line(7, 10, 7 - k, 12, 13); c.Line(7 - k, 12, 6 + 2 * k, 15, 14); c.Line(11, 10, 13 - k, 12, 14); c.Line(13 - k, 12, 12 + k, 15, 5);
      c.Art(0, 2,
        "...00000........",
        "..0deeee000.....",
        ".0de55e0dee00...",
        ".0d0eee0dd5ee0..",
        "0dd0dee0deeeee0.",
        "0ddd0de0ddd00000",
        "0ddd0dd0ddd07795",
        "0677077067700000",
        ".00000000000de0.");
      c.Outline(); Add("crawl" + f, c);
    }
    // espreitador: fica no teto e cai sobre o jogador
    for (int f = 0; f < 3; f++) {
      var c = new Cv(16, 16); var a = f == 1 ? new[] {
        "................", ".....00000......", "....0deee50.....", "...0dd0eeee0000.", "000d00ddd0ee50e0", "0ed0.0dd06778870", "0e0.0edd000000e0", "050.0e0d0d0d0.e0", "050.0e0.0ee0.0e0", "00..050..0e0.050", "....050..050.00.", "....00...050....", ".........00....."
      } : new[] {
        ".....00000......", "....0deee50.....", "...0dd0eeee0....", "..0d00ddd0ee50..", ".0d0.0dd06778870", ".0e0.00dd0000000", "0e50.0d0d0d0.0e0", "0e0..0e00e0..0e5", "0e0.0e0.0e0..0e0", "050.0e0..0e0.0e0", "050.050..050.050", "00..00...00..00."
      };
      c.Art(0, f == 1 ? 2 : 4, a); if (f == 2) { var q = new Cv(16, 16); for (int y = 0; y < 16; y++) for (int x = 0; x < 16; x++) q.Set(x, 15 - y, c.Get(x, y)); c = q; }
      Add(f == 2 ? "stalkh" : "stalk" + f, c);
    }
    // drone
    for (int f = 0; f < 2; f++) {
      var c = new Cv(16, 16);
      if (f == 0) { c.H(0, 2, 6, 14); c.H(10, 2, 6, 14); c.H(1, 2, 2, 5); c.H(12, 2, 2, 5); } else { c.H(2, 2, 3, 13); c.H(11, 2, 3, 13); }
      c.V(3, 3, 3, 14); c.V(12, 3, 3, 14);
      c.Ell(8, 8.2, 6.2, 4.2, G4); c.H(2, 6, 3, 13); c.H(11, 6, 3, 13); c.H(3, 5, 10, 14); c.H(5, 4, 5, 5);
      c.Rect(3, 7, 10, 3, 0); c.H(4, 8, 8, 6); c.H(5 + f, 8, 5, 7); c.H(7 + f, 8, 2, 9);
      c.V(5, 12, 2, 14); c.V(10, 12, 2, 14); c.V(8, 12, 3, 13);
      c.Outline(); Add("drone" + f, c);
    }
    { // torreta de teto (o cano e desenhado pelo codigo)
      var c = new Cv(16, 16); c.Rect(1, 0, 14, 3, 13); c.H(1, 1, 14, 14); c.Set(2, 1, 5); c.Set(13, 1, 5); c.Rect(4, 3, 8, 2, 13); c.V(5, 3, 2, 14);
      c.Ell(8, 8, 5, 4.6, G4); c.Rect(6, 7, 4, 3, 0); c.Rect(7, 8, 2, 1, 8); c.Outline(); Add("turret", c);
    }
    for (int f = 0; f < 2; f++) { // mina flutuante
      var c = new Cv(16, 16);
      foreach (int a in new[] { 0, 45, 90, 135, 180, 225, 270, 315 }) { double q = R(a), l = a % 90 == 0 ? 7.2 : 6.6; c.Line((int)Math.Round(7.5 + 4 * Math.Cos(q)), (int)Math.Round(7.5 + 4 * Math.Sin(q)), (int)Math.Round(7.5 + l * Math.Cos(q)), (int)Math.Round(7.5 + l * Math.Sin(q)), a > 180 ? 5 : 14); }
      c.Ell(8, 8, 5, 5, G4); c.H(3, 8, 10, 0); c.H(4, 9, 8, 13); c.Rect(6, 6, 4, 4, 0); c.Rect(7, 7, 2, 2, f == 0 ? 6 : 8); if (f == 1) c.Set(7, 7, 9); c.Outline(); Add("mine" + f, c);
    }
    { // escudo do escudeiro (voltado para a direita)
      var c = new Cv(8, 24); c.Rect(1, 1, 5, 22, 13); c.V(5, 1, 22, 5); c.V(4, 1, 22, 14); c.V(6, 3, 18, 14); c.H(1, 1, 5, 14); c.Rect(2, 5, 4, 2, 0); c.Set(5, 5, 9); c.Rect(1, 11, 5, 2, 7); c.H(1, 11, 5, 8); c.Set(3, 3, 5); c.Set(3, 20, 5); c.H(1, 17, 5, 0); c.Outline(); Add("shield", c);
    }
    { // entulho que despenca no poco do elevador
      var c = new Cv(16, 16); c.Line(2, 3, 13, 9, 14); c.Line(2, 4, 13, 10, 13); c.Line(2, 5, 13, 11, 5); c.Line(2, 6, 13, 12, 13); c.Line(4, 13, 11, 2, 14); c.Line(5, 13, 12, 2, 13); c.Rect(5, 5, 6, 6, 13); c.H(5, 5, 6, 5); c.V(5, 5, 6, 14); c.Rect(7, 7, 3, 2, 0); c.Set(12, 3, 8); c.Set(3, 12, 8); c.Outline(); Add("junk", c);
    }
    // explosoes
    var rn = new Random(9);
    double[] rad = { 4, 7, 7.6 };
    for (int f = 0; f < 3; f++) {
      var c = new Cv(16, 16); double[] j = new double[12]; for (int i = 0; i < 12; i++) j[i] = .72 + rn.NextDouble() * .34;
      for (int y = 0; y < 16; y++) for (int x = 0; x < 16; x++) {
        double dx = x - 7.5, dy = y - 7.5, d = Math.Sqrt(dx * dx + dy * dy), a = (Math.Atan2(dy, dx) + Math.PI) / (2 * Math.PI) * 12; int i0 = (int)a % 12; double m = j[i0] + (j[(i0 + 1) % 12] - j[i0]) * (a - Math.Floor(a));
        double q = d / (rad[f] * m); if (q > 1) continue;
        int col = f == 0 ? (q < .6 ? 5 : 9) : f == 1 ? (q < .35 ? 5 : q < .62 ? 9 : q < .85 ? 8 : 7) : (q < .55 ? 15 : q < .78 ? ((x + y) % 2 == 0 ? 8 : 6) : ((x + y) % 2 == 0 ? 6 : 15)); c.Set(x, y, col);
      }
      Add("boom" + f, c);
    }
    { var c = new Cv(16, 16); c.Rect(2, 3, 12, 11, 13); c.H(2, 3, 12, 14); c.V(2, 3, 11, 14); c.H(3, 2, 10, 5); c.Rect(4, 5, 8, 7, 0); c.Rect(6, 6, 4, 5, 6); c.Rect(7, 5, 2, 7, 7); c.Rect(5, 7, 6, 3, 7); c.H(6, 7, 3, 8); c.Outline(); Add("i_hp", c); }
    { var c = new Cv(16, 16); c.Rect(2, 3, 12, 11, 13); c.H(2, 3, 12, 14); c.V(2, 3, 11, 14); c.H(3, 2, 10, 5); c.Rect(4, 5, 8, 7, 0); c.Line(9, 5, 6, 8, 9); c.H(6, 8, 4, 5); c.Line(9, 8, 6, 11, 8); c.Outline(); Add("i_en", c); }
    { var c = new Cv(16, 16); c.Rect(1, 3, 14, 11, 2); c.H(1, 3, 14, 3); c.V(1, 3, 11, 3); c.H(2, 2, 12, 4); c.Rect(3, 5, 10, 7, 0); c.Line(4, 8, 11, 6, 9); c.H(4, 8, 8, 5); c.Line(4, 8, 11, 10, 9); c.Outline(); Add("i_w2", c); }
    { var c = new Cv(16, 16); c.Rect(1, 3, 14, 11, 2); c.H(1, 3, 14, 3); c.V(1, 3, 11, 3); c.H(2, 2, 12, 4); c.Rect(3, 5, 10, 7, 0); c.H(4, 7, 8, 7); c.H(4, 8, 8, 5); c.H(4, 9, 8, 7); c.Set(12, 8, 9); c.Outline(); Add("i_w3", c); }
    { var c = new Cv(16, 8); c.Cap(4, 4, 2.2, 12, 4, 1.4, GR, false); c.Rect(2, 2, 2, 5, 7); c.Set(13, 4, 8); c.V(7, 2, 4, 6); c.Outline(); Add("missile", c); }
    Boss(); Draga(); Cadinho(); Turbina(); Tecela();
  }
  static void Boss() { // maquina escavadora, virada para a esquerda
    var c = new Cv(64, 56);
    // chamines
    c.Cap(44, 4, 2.4, 44, 16, 2.4, GRD, false); c.Cap(52, 7, 2.4, 52, 18, 2.4, GRD, true); c.H(42, 3, 5, 14); c.H(50, 6, 5, 14);
    // casco traseiro
    c.Rect(36, 13, 25, 24, 13); c.Rect(37, 14, 22, 3, 5); c.Rect(37, 17, 23, 3, 14); c.V(60, 16, 21, 0); for (int i = 0; i < 4; i++) { c.H(61 - i, 13 + i, 3, 15); c.H(61 - i, 36 - i, 3, 15); } c.Rect(43, 20, 15, 1, 0); c.Rect(43, 32, 15, 2, 6); c.H(43, 32, 15, 7); for (int i = 0; i < 4; i++) c.Rect(44 + i * 4, 29, 2, 2, 0);
    c.Cap(30, 21, 9.5, 42, 17, 6, RD, true);
    // placas
    c.Line(36, 12, 39, 33, 0); c.Line(37, 12, 40, 33, 13); c.Line(48, 17, 50, 35, 0); c.H(41, 24, 7, 0); c.H(41, 25, 7, 13); c.H(41, 27, 7, 0); c.H(41, 28, 7, 13);
    for (int i = 0; i < 3; i++) { c.Set(43 + i * 2, 21, 5); c.Set(53 + i, 22 + i * 3, 5); }
    // cabeca blindada
    c.Cap(18, 17, 7, 28, 15, 6.5, G5, true); c.Rect(10, 15, 15, 4, 0); c.Rect(11, 16, 11, 2, 6); c.H(12, 16, 7, 7); c.H(12, 16, 3, 9); c.Line(24, 9, 26, 21, 0);
    c.Art(12, 21, "0000000000", "0e0e0e0e00", "0d0d0d0d00", "0000000000");
    // moldura do nucleo
    c.Ell(24, 34, 10, 9.4, G5); c.Ell(24, 34, 8, 7.4, new[] { 0, 0, 13 }); c.Ell(24, 34, 7, 6.4, new[] { 0 });
    for (int i = 0; i < 8; i++) c.Set((int)(24 + 8.9 * Math.Cos(i * Math.PI / 4 + .4)), (int)(34 + 8.3 * Math.Sin(i * Math.PI / 4 + .4)), 0);
    // braco canhao
    c.Cap(34, 28, 4.6, 24, 25, 4, RD, true); c.Cap(20, 25, 3.6, 4, 25, 2.8, G5, true); c.Rect(1, 22, 3, 7, 14); c.V(1, 22, 7, 5); c.V(4, 22, 7, 0); c.Rect(0, 24, 2, 3, 0); c.V(11, 22, 7, 0); c.V(15, 21, 8, 0);
    // esteiras
    c.Cap(14, 48, 6.6, 52, 48, 6.6, new[] { 13, 13, 14 }, true); c.Cap(14, 48, 4.4, 52, 48, 4.4, new[] { 0 }, false);
    for (int i = 0; i < 5; i++) { c.Ell(14.5 + i * 9.4, 48, 3.6, 3.6, G4); c.Set(14 + (int)(i * 9.4), 48, 0); c.Set(15 + (int)(i * 9.4), 48, 0); }
    for (int i = 0; i < 12; i++) { c.V(11 + i * 4, 41, 2, 0); c.V(11 + i * 4, 53, 2, 0); }
    Chefe(5, "boss", c);
  }

  // Setor 1, DRAGA S-1: verme de limpeza de esgoto. Cabeca com broca, gomos blindados e cauda; o codigo monta o corpo.
  static void Draga() {
    var c = new Cv(48, 40);
    c.Cap(36, 20, 12, 26, 20, 13.5, G5, false);                                   // cranio
    c.Line(30, 6, 34, 33, 0); c.Line(31, 6, 35, 33, 13); c.Line(39, 9, 42, 30, 0); // chapas
    c.Cap(38, 8, 2.6, 22, 5, 2.2, RD, true); c.Cap(38, 32, 2.6, 22, 35, 2.2, RD, true); // travas vermelhas
    c.Ell(17, 20, 11, 13.2, G5); c.Ell(16, 20, 9, 11, new[] { 13, 13, 14 }); c.Ell(15.5, 20, 7.6, 9.4, new[] { 0 }); // boca
    for (int i = 0; i < 10; i++) { // dentes da broca apontam para dentro
      double a = i * Math.PI / 5 + .3, x = 15.5 + 8.6 * Math.Cos(a), y = 20 + 10.6 * Math.Sin(a), x2 = 15.5 + 4.6 * Math.Cos(a + .35), y2 = 20 + 5.8 * Math.Sin(a + .35);
      c.Line((int)x, (int)y, (int)x2, (int)y2, 14); c.Line((int)x, (int)y - 1, (int)x2, (int)y2, 5); }
    c.Rect(25, 11, 7, 4, 0); c.Rect(26, 12, 5, 2, 7); c.H(26, 12, 2, 9);             // olho
    c.H(35, 14, 4, 0); c.H(35, 17, 4, 0); c.H(35, 20, 4, 0); c.H(35, 15, 4, 13); c.H(35, 18, 4, 13);
    foreach (var q in new[] { new[] { 28, 27 }, new[] { 33, 28 }, new[] { 37, 25 }, new[] { 28, 8 } }) c.Set(q[0], q[1], 5);
    Chefe(1, "draga", c);
    c = new Cv(24, 24); c.Ell(12, 12, 10.6, 10.6, G5); c.Ell(12, 12, 6.6, 6.6, new[] { 13, 13, 14 }); c.Ell(12, 12, 4.4, 4.4, new[] { 0 }); c.Ell(12, 12, 3, 3, new[] { 6, 6, 7 });
    for (int i = 0; i < 6; i++) { double a = i * Math.PI / 3 + .5; c.Set((int)(12 + 8.6 * Math.Cos(a)), (int)(12 + 8.6 * Math.Sin(a)), 0); c.Set((int)(12 + 8.6 * Math.Cos(a)) + 1, (int)(12 + 8.6 * Math.Sin(a)), 5); }
    Chefe(1, "gomo", c);
    c = new Cv(16, 16); c.Ell(8, 8, 6.6, 6.6, G5); c.Ell(8, 8, 3.4, 3.4, new[] { 6, 7, 8 }); Chefe(1, "cauda", c);
  }
  // Setor 2, CADINHO F-2: panela de metal derretido sobre duas pernas, com um martelo de forja.
  static void Cadinho() {
    var c = new Cv(72, 64);
    // pernas
    foreach (int k in new[] { 1, 0 }) { double x = 30 + k * 18; var r = k == 1 ? GRD : G4;
      c.Cap(x, 40, 5, x - 5 + k * 9, 49, 4, r, true); c.Cap(x - 5 + k * 9, 49, 4, x - 2 + k * 3, 57, 3.2, r, false); c.Ell(x - 5 + k * 9, 49, 2.4, 2.4, RD);
      int fx = (int)x - 9 + k * 3; c.Rect(fx, 57, 17, 5, 13); c.H(fx, 57, 17, 5); c.H(fx, 58, 17, 14); c.Rect(fx + 2, 60, 4, 2, 0); c.Rect(fx + 9, 60, 4, 2, 0); }
    // panela
    c.Cap(39, 24, 17.5, 39, 30, 13.5, G5, true); c.Rect(21, 6, 37, 8, 15);
    for (int x = 20; x < 59; x++) { double u = (x - 39) / 19.5; int d = (int)(2.2 * Math.Sqrt(Math.Max(0, 1 - u * u))); c.V(x, 14 - d, 2 * d + 1, x < 30 ? 9 : 8); }
    c.Rect(19, 14, 41, 5, 13); c.H(19, 14, 41, 5); c.H(19, 15, 41, 14); c.H(19, 19, 41, 0); for (int i = 0; i < 6; i++) c.Set(23 + i * 7, 17, 5);
    c.H(24, 12, 28, 9); c.H(26, 11, 20, 5); c.H(30, 13, 22, 8);
    // escorridos de metal
    c.V(27, 15, 9, 8); c.V(28, 15, 6, 9); c.V(50, 15, 12, 8); c.V(51, 15, 9, 7);
    // comporta do nucleo e faixas
    c.Rect(29, 25, 19, 13, 0); c.Rect(30, 26, 17, 11, 6); c.Rect(31, 27, 15, 9, 7); c.Rect(33, 29, 11, 5, 8); c.H(34, 30, 8, 9); for (int i = 0; i < 5; i++) c.V(31 + i * 4, 25, 13, 0);
    c.Line(22, 22, 25, 36, 0); c.Line(55, 22, 52, 36, 0);
    // olho
    c.Rect(33, 20, 11, 4, 0); c.H(34, 21, 9, 7); c.H(34, 22, 9, 6); c.H(35, 21, 3, 9);
    Chefe(2, "cadinho", c);
    c = new Cv(24, 24); c.Rect(2, 4, 17, 17, 13); c.Rect(2, 4, 17, 2, 5); c.Rect(2, 6, 17, 3, 14); c.V(2, 4, 17, 14); c.V(18, 4, 17, 0); c.Rect(9, 1, 5, 4, 14); c.V(9, 1, 4, 5); c.H(4, 11, 12, 0); c.H(4, 12, 12, 7);
    for (int i = 0; i < 17; i++) for (int j = 0; j < 5; j++) c.Set(2 + i, 17 + j, (i + j) / 3 % 2 == 0 ? 8 : 0); Chefe(2, "martelo", c);
  }
  // Setor 3, TURBINA V-3: motor voador; o codigo gira as pas dentro do aro.
  static void Turbina() {
    var c = new Cv(64, 64);
    c.Cap(49, 12, 5, 59, 6, 3, RD, false); c.Cap(49, 52, 5, 59, 58, 3, RD, false);   // aletas
    c.Rect(50, 24, 12, 16, 13); c.Rect(50, 25, 12, 3, 5); c.Rect(50, 28, 12, 4, 14); c.V(58, 24, 16, 0); c.V(61, 26, 12, 8); c.V(60, 26, 12, 7); // exaustor
    c.Ell(30, 32, 28.5, 28.5, G5); c.Ell(30, 32, 24.5, 24.5, new[] { 13, 13, 14 }); c.Ell(30, 32, 22.5, 22.5, new[] { 0 });
    for (int y = 0; y < 64; y++) for (int x = 0; x < 64; x++) { double dx = x + .5 - 30, dy = y + .5 - 32; if (dx * dx + dy * dy < 21.5 * 21.5) c.Set(x, y, 1); }
    for (int i = 0; i < 12; i++) { double a = i * Math.PI / 6 + .26; int x = (int)(30 + 26.6 * Math.Cos(a)), y = (int)(32 + 26.6 * Math.Sin(a)); c.Rect(x, y, 2, 2, 0); c.Set(x, y, 5); }
    foreach (double a in new[] { -2.5, -0.64, 0.64, 2.5 }) { int x = (int)(30 + 26 * Math.Cos(a)), y = (int)(32 + 26 * Math.Sin(a)); c.Rect(x - 3, y - 3, 7, 7, 0); c.Rect(x - 2, y - 2, 5, 5, 6); c.H(x - 2, y - 2, 5, 8); c.V(x - 2, y - 2, 5, 7); }
    // canhoes laterais
    foreach (int y in new[] { 4, 58 }) { c.Cap(32, y, 3.4, 20, y, 2.6, G5, true); c.Rect(17, y - 2, 3, 5, 14); c.V(17, y - 2, 5, 5); c.Rect(16, y - 1, 2, 3, 0); }
    Chefe(3, "turbina", c);
    c = new Cv(24, 24); c.Ell(12, 12, 10.4, 10.4, G5); c.Ell(12, 12, 7.4, 7.4, new[] { 0 }); c.Ell(12, 12, 6, 6, new[] { 13, 14, 14 }); for (int i = 0; i < 4; i++) c.H(6, 8 + i * 2, 12, 0); Chefe(3, "cubo", c);
  }
  // Setor 4, TECELA E-4: aranha mecanica pendurada nos cabos do poco; as pernas sao desenhadas pelo codigo.
  static void Tecela() {
    var c = new Cv(56, 48);
    c.Cap(28, 2, 2, 28, 10, 2.4, GRD, false); c.Rect(22, 6, 13, 5, 13); c.H(22, 6, 13, 5); c.H(22, 7, 13, 14);  // engate do cabo
    c.Cap(28, 18, 12, 28, 16, 11, G5, true); c.Line(18, 10, 23, 26, 0); c.Line(38, 10, 33, 26, 0); c.Line(19, 10, 24, 26, 13); // abdome
    c.Cap(20, 13, 3, 17, 21, 2.4, RD, true); c.Cap(36, 13, 3, 39, 21, 2.4, RD, true);
    c.Ell(28, 32, 14.5, 10.5, G5); c.Ell(28, 33, 11.5, 7.6, new[] { 13, 13, 14 }); c.Ell(28, 33, 9.4, 6, new[] { 0 });              // cabeca
    foreach (var q in new[] { new[] { 16, 27 }, new[] { 20, 24 }, new[] { 34, 24 }, new[] { 38, 27 } }) { c.Rect(q[0] - 1, q[1] - 1, 4, 4, 0); c.Rect(q[0], q[1], 2, 2, 7); c.Set(q[0], q[1], 9); } // olhos
    foreach (int k in new[] { -1, 1 }) { c.Cap(28 + k * 7, 40, 2.6, 28 + k * 4, 45, 1.2, G5, true); c.Set(28 + k * 4, 46, 8); c.Set(28 + k * 4, 45, 5); c.Ell(28 + k * 14, 30, 3, 3, G4); c.Set(28 + k * 14, 30, 0); }
    Chefe(4, "tecela", c);
  }

  // ---------------------------------------------------------------- CENARIO
  static int P(int i, int[] r) { return i == 0 ? 0 : r[i - 1]; }
  static void VPipe(Cv c, int x, int y0, int y1, int[] r) { int[] q = { 0, 1, 2, 3, 2, 2, 2, 1, 2, 1, 1, 0, 1, 0, 1, 0 }; for (int i = 0; i < 16; i++) c.V(x + i, y0, y1 - y0, P(q[i], r)); }
  static void VFl(Cv c, int x, int y, int[] r) { int[] q = { 1, 2, 3, 3, 3, 2, 2, 2, 2, 2, 1, 1, 1, 0, 1, 0 }; for (int i = 0; i < 16; i++) { c.V(x + i, y, 8, P(q[i], r)); c.Set(x + i, y, 0); c.Set(x + i, y + 1, i < 13 ? r[2] : r[0]); c.Set(x + i, y + 6, r[0]); c.Set(x + i, y + 7, 0); } c.Set(x + 3, y + 4, 0); c.Set(x + 11, y + 4, 0); }
  static void HPipe(Cv c, int x0, int y, int x1, int[] r) { int[] q = { 0, 2, 3, 2, 1, 1, 0, 1 }; for (int j = 0; j < 8; j++) c.H(x0, y + j, x1 - x0, P(q[j], r)); c.H(x0, y + 7, x1 - x0, 0); }
  static void HJ(Cv c, int x, int y, int[] r) { c.Rect(x, y, 8, 8, 0); c.Rect(x + 1, y, 6, 8, r[1]); c.V(x + 2, y, 8, r[2]); c.H(x + 1, y + 1, 5, r[2]); c.V(x + 6, y, 8, r[0]); c.H(x + 1, y + 7, 6, r[0]); }
  static void Panel(Cv c, int x, int y, int w, int h, int[] r) { c.Rect(x, y, w, h, 0); c.Rect(x + 1, y + 1, w - 2, h - 2, r[0]); c.H(x + 1, y + 1, w - 2, r[1]); c.V(x + 1, y + 1, h - 2, r[1]); c.Set(x + 3, y + 3, r[2]); c.Set(x + w - 4, y + 3, r[2]); c.Set(x + 3, y + h - 4, r[2]); c.Set(x + w - 4, y + h - 4, r[2]); }
  static void Vent(Cv c, int x, int y, int[] r) { Panel(c, x, y, 16, 16, r); c.Rect(x + 3, y + 5, 10, 7, 0); for (int i = 0; i < 3; i++) c.H(x + 3, y + 5 + i * 2, 10, r[1]); }
  static void Truss(Cv c, int x, int y0, int y1, int[] r) { for (int y = y0; y < y1; y += 16) { c.V(x + 1, y, 16, r[2]); c.V(x + 2, y, 16, r[0]); c.V(x + 13, y, 16, r[1]); c.V(x + 14, y, 16, r[0]); c.Line(x + 3, y, x + 12, y + 15, r[1]); c.Line(x + 12, y, x + 3, y + 15, r[0]); c.H(x + 1, y, 14, r[1]); c.Set(x + 7, y + 7, r[2]); c.Set(x + 8, y + 7, r[2]); } }
  static void Bricks(Cv c, int x, int y, int w, int h, int[] r) { for (int j = 0; j < h; j++) for (int i = 0; i < w; i++) { int row = j / 8, ii = (i + (row % 2) * 8) % 16, jj = j % 8; int col = jj == 7 || ii == 15 ? 0 : jj == 0 ? r[1] : r[0]; c.Set(x + i, y + j, col); } }
  static void Lamp(Cv c, int x, int y) { c.Rect(x, y, 16, 3, 0); c.H(x + 1, y, 14, 14); c.H(x + 1, y + 1, 14, 13); c.Rect(x + 3, y + 3, 10, 2, 9); c.H(x + 4, y + 3, 8, 5); }
  static void Console(Cv c, int x, int y, int[] r) { // 24x24
    c.Rect(x, y, 24, 24, 0); c.Rect(x + 1, y + 1, 22, 13, r[0]); c.H(x + 1, y + 1, 22, r[2]); c.V(x + 1, y + 1, 13, r[1]); c.Rect(x + 4, y + 4, 10, 7, 0); c.H(x + 5, y + 6, 6, 3); c.H(x + 5, y + 8, 8, 2); c.H(x + 5, y + 5, 3, 4);
    c.Set(x + 17, y + 4, 7); c.Set(x + 19, y + 4, 9); c.Set(x + 17, y + 7, 3); c.Set(x + 19, y + 7, 7); c.H(x + 16, y + 10, 5, r[1]);
    c.Rect(x + 1, y + 15, 22, 9, r[0]); c.H(x + 1, y + 15, 22, r[1]); c.V(x + 11, y + 16, 8, 0); c.V(x + 12, y + 16, 8, r[1]); }
  static void Tank(Cv c, int x, int y, int[] r) { // 32x48 tanque
    int[] q = { 0, 1, 1, 2, 2, 3, 3, 3, 2, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 1, 1, 1, 1, 1, 0, 1, 1, 0, 1, 0, 1, 0 };
    for (int i = 0; i < 32; i++) { int cut = i < 2 || i > 29 ? 4 : i < 5 || i > 26 ? 2 : 1; c.V(x + i, y + cut, 48 - cut, P(q[i], r)); c.Set(x + i, y + cut, i < 24 ? r[2] : r[0]); }
    foreach (int j in new[] { 14, 34 }) { c.H(x, y + j, 32, 0); c.H(x, y + j + 1, 31, r[2]); c.H(x, y + j + 2, 31, r[0]); c.H(x, y + j + 3, 32, 0); }
    c.Rect(x + 11, y + 20, 8, 8, 0); c.Rect(x + 12, y + 21, 6, 6, r[1]); c.Line(x + 13, y + 25, x + 16, y + 22, 7); }
  static void Fan(Cv c, int x, int y, int[] r) { // 32x32
    Panel(c, x, y, 32, 32, r); for (int j = 0; j < 32; j++) for (int i = 0; i < 32; i++) { double dx = i - 15.5, dy = j - 15.5, d = Math.Sqrt(dx * dx + dy * dy), a = Math.Atan2(dy, dx) + d * .06; if (d < 14) c.Set(x + i, y + j, d > 12.8 ? r[2] : d > 11.6 ? 0 : d < 3 ? r[2] : ((a + 10) * 5 / (2 * Math.PI)) % 1 < .5 ? r[1] : 0); } }
  static void Hazard(Cv c, int x, int y, int w) { for (int j = 0; j < 8; j++) for (int i = 0; i < w; i++) c.Set(x + i, y + j, j == 0 || j == 7 ? 0 : ((i + j) / 4) % 2 == 0 ? 8 : 0); }
  static void Sign9(Cv c, int x, int y, int[] r) { Panel(c, x, y, 24, 32, r); c.Rect(x + 7, y + 6, 11, 11, 12); c.Rect(x + 10, y + 9, 5, 5, r[0]); c.Rect(x + 14, y + 16, 4, 10, 12); c.Rect(x + 7, y + 23, 9, 3, 12); c.H(x + 7, y + 10, 3, r[0]); c.H(x + 14, y + 20, 4, r[0]); }
  static void Door(Cv c, int x, int y) { // 32x40
    c.Rect(x, y, 32, 40, 0); c.Rect(x + 1, y + 1, 30, 39, 13); c.H(x + 1, y + 1, 30, 5); c.V(x + 1, y + 1, 39, 14); c.Rect(x + 5, y + 8, 22, 32, 0);
    c.Rect(x + 6, y + 9, 10, 31, 2); c.Rect(x + 16, y + 9, 10, 31, 2); c.V(x + 6, y + 9, 31, 3); c.V(x + 17, y + 9, 31, 3); c.V(x + 15, y + 9, 31, 0); c.V(x + 16, y + 9, 31, 0); c.H(x + 6, y + 9, 9, 4); c.H(x + 17, y + 9, 9, 4);
    for (int i = 0; i < 3; i++) { c.H(x + 8, y + 15 + i * 8, 6, 0); c.H(x + 8, y + 16 + i * 8, 6, 3); c.H(x + 18, y + 15 + i * 8, 6, 0); c.H(x + 18, y + 16 + i * 8, 6, 3); }
    c.Rect(x + 12, y + 3, 8, 3, 0); c.H(x + 13, y + 4, 6, 9); }

  static void PaintSolids(Level L) {
    var c = L.main; int[] r = FG;
    for (int x = 0; x < L.w; x++) for (int y = 0; y < 34; y++) {
      int v = L.s[x, y]; if (v == 0) continue; int X = x * 8, Y = y * 8;
      if (v == 2) {
        c.Rect(X, Y, 8, 8, 15); c.H(X, Y, 8, 12); c.H(X, Y + 1, 8, 11); c.H(X, Y + 2, 8, 0); c.H(X, Y + 3, 8, 11); c.H(X, Y + 5, 8, 10); c.H(X, Y + 6, 8, 0); c.H(X, Y + 4, 8, 0); c.Line(X + (x % 2) * 4, Y + 4, X + 3 + (x % 2) * 4, Y + 4, 10);
        if (x < 1 || L.s[x - 1, y] != 2) { c.V(X, Y, 7, 12); c.V(X + 1, Y + 1, 5, 0); } if (L.s[x + 1, y] != 2) { c.V(X + 7, Y, 7, 10); c.V(X + 6, Y + 1, 5, 0); }
        continue;
      }
      // miolo
      for (int j = 0; j < 8; j++) for (int i = 0; i < 8; i++) {
        int gx = X + i, gy = Y + j, col;
        if (L.n == 1) { int row = gy / 8, ii = (gx + (row % 2) * 8) % 16, jj = gy % 8; col = jj == 7 || ii == 15 ? 0 : jj == 0 || ii == 0 ? 11 : 10; if (jj == 5 && ii == 11) col = 1; if (jj == 3 && ii == 4) col = 1; }
        else if (L.n == 2) { int ii = gx % 16, jj = gy % 16; col = ii == 15 || jj == 15 ? 0 : ii == 0 || jj == 0 ? 11 : 10; if ((ii == 3 || ii == 12) && (jj == 3 || jj == 12)) col = 12; if ((ii == 4 || ii == 13) && (jj == 4 || jj == 13)) col = 0; if (ii > 5 && ii < 10 && jj > 5 && jj < 10) col = jj == 6 ? 0 : 1; }
        else if (L.n == 3) { int ii = gx % 32, jj = gy % 16; col = ii == 31 || jj == 15 ? 0 : ii == 0 || jj == 0 ? 11 : 10; if (ii > 2 && ii < 29 && jj > 1 && jj < 14) { if (ii == jj * 2 + 1 || ii == jj * 2) col = 11; if (30 - ii == jj * 2 || 31 - ii == jj * 2) col = 1; } if ((ii == 2 || ii == 28) && (jj == 2 || jj == 12)) col = 12; }
        else if (L.n == 4) { int ii = gx % 16, jj = gy % 16; col = ii == 15 || jj == 15 ? 0 : ii == 0 || jj == 0 ? 11 : 10; if (ii > 2 && ii < 13) { if (jj == 4 || jj == 9) col = 0; if (jj == 5 || jj == 10) col = 1; if (jj == 6 || jj == 11) col = 11; } if (ii == 2 && jj == 2 || ii == 13 && jj == 13) col = 12; }
        else { int ii = gx % 16, jj = gy % 16; col = jj == 15 || ii == 15 ? 0 : jj < 2 ? 11 : ii == 4 || ii == 10 ? 0 : ii == 5 || ii == 11 ? 11 : 10; if (jj == 2) col = 0; if (jj == 13) col = 1; }
        c.Set(gx, gy, col);
      }
      bool up = y > 0 && L.s[x, y - 1] != 1 && L.s[x, y - 1] != 5, dn = y < 33 && L.s[x, y + 1] != 1, lf = x > 0 && L.s[x - 1, y] != 1 && L.s[x - 1, y] != 5, rt = x < L.w - 1 && L.s[x + 1, y] != 1 && L.s[x + 1, y] != 5;
      if (L.n == 4) { if (y == 16) dn = false; if (y == 17) up = false; } // no setor 4 as linhas 17-33 guardam as paredes do poco
      if (dn) { c.H(X, Y + 7, 8, 10); c.H(X, Y + 6, 8, 11); c.H(X, Y + 5, 8, 0); c.H(X, Y + 4, 8, 10); }
      if (lf) { c.V(X, Y, 8, 12); c.V(X + 1, Y, 8, 11); c.V(X + 2, Y, 8, 0); }
      if (rt) { c.V(X + 7, Y, 8, 10); c.V(X + 6, Y, 8, 0); }
      if (v == 5) { c.Rect(X, Y, 8, 8, 0); c.H(X, Y, 8, 14); c.H(X, Y + 1, 8, 13); c.Rect(X + 2, Y + 3, 4, 3, 13); c.H(X + 2, Y + 3, 4, 14); c.H(X, Y + 7, 8, 11); }
      else if (up) { c.H(X, Y, 8, 12); c.H(X, Y + 1, 8, 12); c.H(X, Y + 2, 8, 11); c.H(X, Y + 3, 8, 0); c.Rect(X, Y + 4, 8, 3, 0); for (int i = 0; i < 4; i++) { c.V(X + i * 2, Y + 4, 2, i % 2 == 0 ? 11 : 10); } c.H(X, Y + 7, 8, 10); if (lf) c.V(X, Y, 7, 12); if (rt) c.V(X + 7, Y, 8, 10); }
    }
  }
  static void Far1(Cv c) { c.Rect(0, 0, 480, 136, 0); for (int x = 0; x < 480; x += 80) { for (int j = 24; j < 136; j += 8) { c.H(x, j, 80, 1); } c.Rect(x + 16, 58, 48, 78, 0); for (int i = 0; i < 48; i++) { int yy = 58 - (int)(Math.Sqrt(Math.Max(0, 24 * 24 - (i - 23.5) * (i - 23.5))) * .7); c.V(x + 16 + i, yy - 3, 2, 10); c.V(x + 16 + i, yy, 58 - yy, 0); } c.V(x + 14, 58, 78, 10); c.V(x + 65, 58, 78, 1); }
    VPipe(c, 32, 0, 136, DK); VFl(c, 32, 64, DK); VPipe(c, 192, 0, 136, DK); VPipe(c, 208, 0, 136, DK); VFl(c, 192, 88, DK); VFl(c, 208, 88, DK); VPipe(c, 360, 0, 136, DK); HPipe(c, 0, 104, 480, DK); HPipe(c, 0, 24, 480, DK); }
  static void Far2(Cv c) { c.Rect(0, 0, 480, 136, 0); for (int x = 0; x < 480; x += 96) { Truss(c, x, 8, 136, DK); c.H(x, 48, 96, 1); c.H(x, 50, 96, 10); c.H(x, 55, 96, 1); for (int i = 0; i < 96; i += 8) c.Line(x + i, 54, x + i + 4, 51, 1); }
    Tank(c, 24, 88, DK); Tank(c, 56, 88, DK); Fan(c, 128, 72, DK); Tank(c, 216, 88, DK); Fan(c, 304, 72, DK); VPipe(c, 256, 0, 136, DK); VPipe(c, 440, 0, 136, DK); VFl(c, 440, 72, DK); HPipe(c, 0, 24, 480, DK); }
  static void Far3(Cv c) { c.Rect(0, 0, 480, 136, 0); for (int x = 0; x < 480; x += 32) { for (int y = 16; y < 136; y += 24) { c.H(x + 4, y, 24, 1); c.H(x + 2, y + 2, 28, 1); c.V(x + 4, y + 4, 16, 1); c.V(x + 27, y + 4, 16, 1); c.Rect(x + 12, y + 8, 8, 8, 1); c.H(x + 12, y + 8, 8, 10); } }
    for (int x = 64; x < 480; x += 160) { VPipe(c, x, 0, 136, DK); VPipe(c, x + 16, 0, 136, DK); VFl(c, x, 48, DK); VFl(c, x + 16, 48, DK); VFl(c, x, 96, DK); VFl(c, x + 16, 96, DK); } }

  static void Duct(Cv c, int x0, int y, int x1, int[] r) { int[] q = { 0, 1, 2, 3, 3, 2, 2, 2, 2, 1, 1, 2, 1, 1, 1, 1, 0, 1, 1, 0, 1, 0, 1, 0 }; for (int j = 0; j < 24; j++) c.H(x0, y + j, x1 - x0, P(q[j], r)); for (int x = x0; x < x1; x += 48) { c.V(x, y, 24, 0); c.V(x + 1, y, 23, r[2]); c.V(x + 2, y + 1, 22, r[1]); c.V(x + 3, y, 24, 0); } }
  static void Louver(Cv c, int x, int y, int w, int h, int[] r) { Panel(c, x, y, w, h, r); c.Rect(x + 4, y + 4, w - 8, h - 8, 0); for (int j = 4; j < h - 6; j += 4) { c.H(x + 4, y + j, w - 8, r[2]); c.H(x + 4, y + j + 1, w - 8, r[1]); } }
  static void FarV(Cv c) { c.Rect(0, 0, 480, 136, 0); for (int x = 0; x < 480; x += 8) for (int y = 0; y < 136; y += 8) if (x / 8 % 10 < 4) { c.H(x, y + 2, 8, 1); c.H(x, y + 6, 8, 1); }
    foreach (int x in new[] { 40, 200, 360 }) for (int j = -40; j <= 40; j++) for (int i = -40; i <= 40; i++) { double d = Math.Sqrt(i * i + j * j), a = Math.Atan2(j, i) + d * .02; if (d > 40) continue; c.Set(x + 40 + i, 72 + j, d > 38.5 ? 10 : d > 36 ? 0 : d > 35 ? 1 : d < 6 ? 10 : ((a + 10) * 6 / (2 * Math.PI)) % 1 < .5 ? 1 : 0); }
    HPipe(c, 0, 8, 480, DK); HPipe(c, 0, 120, 480, DK); for (int x = 0; x < 480; x += 160) VPipe(c, x + 136, 0, 136, DK); }
  static void FarE(Cv c) { c.Rect(0, 0, 480, 136, 0); for (int x = 0; x < 480; x += 48) { c.V(x, 0, 136, 10); c.V(x + 1, 0, 136, 1); c.V(x + 8, 0, 136, 1); for (int y = 0; y < 136; y += 8) c.H(x + 2, y, 6, 1); foreach (int y in new[] { 10, 78 }) { c.H(x, y, 48, 10); c.H(x, y + 5, 48, 1); for (int i = 0; i < 48; i += 8) c.Line(x + i, y + 4, x + i + 4, y + 1, 1); } }
    for (int x = 24; x < 480; x += 96) foreach (int y in new[] { 24, 92 }) { c.Rect(x, y, 16, 32, 0); c.H(x, y, 16, 10); c.V(x, y, 32, 1); c.V(x + 15, y, 32, 1); c.H(x, y + 31, 16, 1); c.Rect(x + 4, y + 6, 8, 3, 1); c.Rect(x + 4, y + 14, 8, 3, 1); } }
  static void Beam(Cv c, int x0, int y, int x1, int[] r) { c.Rect(x0, y, x1 - x0, 16, 0); c.H(x0, y + 1, x1 - x0, r[2]); c.H(x0, y + 2, x1 - x0, r[1]); c.H(x0, y + 13, x1 - x0, r[1]); c.H(x0, y + 14, x1 - x0, r[0]); for (int x = x0; x < x1; x += 16) { c.Line(x, y + 12, x + 7, y + 4, r[1]); c.Line(x + 8, y + 4, x + 15, y + 12, r[1]); c.V(x + 7, y + 3, 10, r[0]); } }
  static void Box(Cv c, int x, int y) { c.Rect(x, y, 16, 16, 0); c.Rect(x + 1, y + 1, 14, 14, 10); c.H(x, y, 16, 12); c.H(x + 1, y + 1, 14, 11); c.V(x + 1, y + 1, 14, 11); c.Rect(x + 3, y + 3, 10, 10, 0); c.Rect(x + 4, y + 4, 8, 8, 10); c.Line(x + 3, y + 12, x + 12, y + 3, 11); c.Line(x + 3, y + 13, x + 12, y + 4, 0); c.Set(x + 2, y + 2, 12); c.Set(x + 13, y + 2, 12); c.Set(x + 2, y + 13, 12); c.Set(x + 13, y + 13, 12); }

  // Setor 3: dutos. As colunas de vento sustentam o jogador; no fundo dos fossos giram helices.
  static Level LVent() {
    var L = new Level(3, 200, "VENTILA}C~AO"); var c = L.main; FarV(L.far);
    L.Room(0, 83, 3, 13); L.Wind(12, 26, 3, 13, -55, 0);
    L.Fill(36, 46, 8, 13, 1); L.Wind(32, 35, 6, 13, 0, 34);
    L.Acid(56, 67, 14, 17, 132); L.Wind(56, 67, 8, 17, 0, 34);
    L.Plat(71, 11, 3); L.Plat(75, 8, 4);
    L.Room(84, 93, 3, 30); L.Plat(84, 17, 4); L.Plat(90, 21, 4); L.Plat(84, 26, 4); L.Wind(84, 93, 12, 28, 0, 11); L.zones.Add(new[] { 84, 93 });
    L.Room(72, 83, 20, 25);
    L.Room(94, 151, 20, 30); L.Acid(106, 113, 31, 33, 260); L.Wind(101, 116, 20, 33, 60, 0); L.Acid(130, 132, 31, 33, 260); L.Wind(124, 140, 20, 33, -50, 0);
    L.Room(152, 163, 3, 30); L.Fill(160, 163, 22, 30, 1); L.Plat(156, 20, 4); L.Wind(152, 155, 19, 30, 0, 34); L.Wind(160, 163, 7, 21, 0, 34); L.zones.Add(new[] { 152, 163 });
    L.Room(164, 199, 3, 13); L.Acid(172, 185, 14, 17, 132); L.Wind(172, 185, 10, 17, 0, 34); L.Fill(178, 180, 3, 5, 1);
    for (int yo = 0; yo < 272; yo += 136) {
      foreach (int x in new[] { 6, 48, 96, 144, 186 }) for (int i = 0; i < 2; i++) Louver(c, (x + i * 6) * 8, 72 + yo, 48, 32, BG);
      Duct(c, 0, 40 + yo, 200 * 8, BG);
      foreach (int x in new[] { 2, 30, 70, 94, 120, 142, 168 }) { VPipe(c, x * 8, yo, 136 + yo, BG); VFl(c, x * 8, 32 + yo, BG); VFl(c, x * 8, 64 + yo, BG); }
    }
    OnFloor(L, 3, 3, (x, y) => Console(c, x, y, BG), 5, 68, 98, 188); Lamps(L, 8, 28, 40, 52, 72, 80, 98, 118, 122, 146, 166, 190);
    foreach (var f in new[] { new[] { 20, 9, 22 }, new[] { 50, 9, 20 }, new[] { 88, 10, 26 }, new[] { 109, 26, 22 }, new[] { 136, 26, 22 }, new[] { 157, 15, 26 }, new[] { 193, 8, 16 } }) if (f[0] != 193) L.E("fan", f[0], f[1], f[2]);
    L.E("crawler", 17, 14); L.E("sent", 28, 14); L.E("crawler", 43, 8); L.E("mine", 50, 6); L.E("mine", 63, 5); L.E("sent", 79, 14); L.E("i_hp", 76, 8);
    L.E("turret", 86, 3); L.E("i_en", 74, 26); L.E("crawler", 79, 26);
    L.E("crawler", 99, 31); L.E("mine", 116, 25); L.E("sent", 121, 31); L.E("turret", 127, 20); L.E("sent", 138, 31); L.E("i_hp", 145, 31); L.E("crawler", 149, 31);
    L.E("mine", 157, 16); L.E("mine", 161, 9); L.E("mine", 176, 7); L.E("mine", 184, 8); L.E("i_en", 168, 14); L.E("sent", 191, 14);
    OnFloor(L, 4, 5, (x, y) => { Door(c, x, y); L.E("door", x / 8, y / 8 + 5); }, 195);
    L.Cp(3, 14); L.Cp(49, 14); L.Cp(70, 14); L.Cp(96, 31); L.Cp(118, 31); L.Cp(144, 31); L.Cp(166, 14); PaintSolids(L); return L;
  }
  static void Poco(Level L, int k) {
    var c = L.main;
      int x = k * 30; L.Room(x + 2, x + 27, 17, 33); if (k == 0) L.Room(x, x + 1, 20, 30); if (k == 1) L.Room(x + 28, x + 29, 20, 30);
      if (k == 0) L.Fill(x, x + 3, 31, 33, 1); if (k == 1) L.Fill(x + 26, x + 29, 31, 33, 1);
      int X = x * 8 + 16, Y = 136; c.Rect(X, Y, 208, 136, 15);
      foreach (int px in new[] { 24, 168 }) { c.V(X + px, Y, 136, 0); c.V(X + px + 1, Y, 136, 11); c.V(X + px + 2, Y, 136, 10); c.V(X + px + 13, Y, 136, 10); c.V(X + px + 14, Y, 136, 1); c.V(X + px + 15, Y, 136, 0); for (int j = 0; j < 136; j += 8) { c.H(X + px + 3, Y + j, 10, 10); c.H(X + px + 3, Y + j + 1, 10, 0); } }
      foreach (int j in new[] { 8, 76 }) { Beam(c, X, Y + j, X + 208, BG); }
      foreach (int j in new[] { 24, 92 }) { Panel(c, X + 56, Y + j, 32, 32, BG); Panel(c, X + 120, Y + j, 32, 32, BG); Lamp(c, X + 96, Y + j); }
      Hazard(c, X + 88, Y + 60, 32); Vent(c, X + 96, Y + 112, BG);
  }
  static void Cabine(Cv c, int x) { int X = x * 8, Y = 112; c.Rect(X, Y, 176, 16, 15); c.H(X, Y, 176, 5); c.H(X, Y + 1, 176, 14); c.H(X, Y + 2, 176, 13); c.Rect(X, Y + 3, 176, 6, 0); for (int i = 0; i < 176; i++) for (int j = 0; j < 4; j++) if (((i + j) / 4) % 2 == 0) c.Set(X + i, Y + 4 + j, 8); c.H(X, Y + 9, 176, 14); c.H(X, Y + 10, 176, 13); c.H(X, Y + 11, 176, 0); for (int i = 0; i < 176; i += 16) { c.Line(X + i, Y + 11, X + i + 7, Y + 15, 13); c.Line(X + i + 8, Y + 15, X + i + 15, Y + 11, 13); } c.H(X, Y + 15, 176, 14); c.V(X, Y, 16, 14); c.V(X + 175, Y, 16, 13); }
  // Setor 4: elevador. Linhas 0-16: corredores e as duas plataformas. Linhas 17-33, em blocos de 30 colunas:
  // 0 = poco na saida, 1 = poco na chegada, 2 = trecho que se repete durante a descida.
  static Level LElev() {
    var L = new Level(4, 176, "ELEVADOR"); var c = L.main; FarE(L.far);
    L.Room(0, 175, 3, 13); L.Acid(91, 94, 14, 16, 132);
    L.Fill(14, 15, 12, 13, 1); L.Fill(22, 25, 12, 13, 1); L.Fill(24, 25, 10, 11, 1); L.Fill(103, 106, 12, 13, 1);
    for (int k = 0; k < 3; k++) Poco(L, k);
    foreach (int x in new[] { 50, 120 }) { L.Room(x, x + 29, 0, 16); L.Fill(x, x + 1, 0, 2, 1); L.Fill(x, x + 3, 14, 16, 1); L.Fill(x + 26, x + 29, 14, 16, 1); L.Fill(x + 28, x + 29, 0, 2, 1); L.Fill(x + 4, x + 25, 14, 15, 1); L.rides.Add(new[] { x }); L.pits.Add(new[] { x, x + 29, 138, 1 }); }
    foreach (int x in new[] { 2, 18, 34, 84, 98, 110, 154, 166 }) for (int i = 0; i < 2; i++) for (int j = 0; j < 2; j++) Panel(c, (x + i * 4) * 8, 48 + j * 32, 32, 32, BG);
    foreach (var q in new[] { new[] { 0, 50 }, new[] { 80, 120 }, new[] { 150, 176 } }) { Beam(c, q[0] * 8, 24, q[1] * 8, BG); HPipe(c, q[0] * 8, 40, q[1] * 8, BG); }
    foreach (int x in new[] { 12, 28, 44, 94, 116, 162 }) { VPipe(c, x * 8, 40, 136, BG); VFl(c, x * 8, 72, BG); }
    OnFloor(L, 3, 3, (x, y) => Console(c, x, y, BG), 7, 46, 85, 115, 156); Lamps(L, 9, 20, 32, 42, 84, 98, 112, 154, 168);
    L.E("crawler", 12, 14); L.E("sent", 19, 14); L.E("crawler", 29, 14); L.E("i_en", 24, 10); L.E("guard", 37, 14); L.E("i_hp", 44, 14);
    L.E("drone", 95, 6); L.E("guard", 101, 14); L.E("sent", 105, 12); L.E("turret", 110, 3); L.E("i_hp", 116, 14);
    L.E("i_en", 153, 14); L.E("crawler", 160, 14); L.E("sent", 165, 14);
    OnFloor(L, 4, 5, (x, y) => { Door(c, x, y); L.E("door", x / 8, y / 8 + 5); }, 170);
    L.Cp(3, 14); L.Cp(46, 14); L.Cp(82, 14); L.Cp(116, 14); L.Cp(152, 14); PaintSolids(L);
    foreach (var b in new[] { new[] { 14, 12 }, new[] { 22, 12 }, new[] { 24, 12 }, new[] { 24, 10 }, new[] { 103, 12 }, new[] { 105, 12 } }) Box(c, b[0] * 8, b[1] * 8);
    Cabine(c, 54); Cabine(c, 124);
    return L;
  }

  // Cada mapa tem 34 linhas: andar de cima (3-13, piso 14) e de baixo (20-30, piso 31).
  // Comeca todo macico e as salas sao escavadas com Room().
  static void Lamps(Level L, params int[] xs) { foreach (int x in xs) foreach (int y in new[] { 3, 20 }) if (x + 1 < L.w && L.s[x, y] == 0 && L.s[x + 1, y] == 0 && L.s[x, y - 1] == 1 && L.s[x + 1, y - 1] == 1) { Lamp(L.main, x * 8, y * 8); L.E("lamp", x, y); } }
  // objeto apoiado no piso, so onde houver chao plano e espaco livre
  static void OnFloor(Level L, int w, int h, Action<int, int> draw, params int[] xs) {
    foreach (int x in xs) for (int y = 5; y < 33; y++) { bool ok = true; for (int i = 0; i < w && ok; i++) { if (x + i >= L.w || L.s[x + i, y] != 1) ok = false; for (int j = 1; j <= h && ok; j++) if (y - j < 0 || L.s[x + i, y - j] != 0) ok = false; } if (ok) draw(x * 8, (y - h) * 8); }
  }
  static Level L1() {
    var L = new Level(1, 200, "DRENAGEM"); var c = L.main; Far1(L.far);
    L.Room(0, 99, 3, 13); L.Fill(22, 23, 12, 13, 1); L.Fill(34, 39, 12, 13, 1); L.Fill(40, 45, 10, 13, 1); L.Fill(50, 60, 12, 13, 1); L.Plat(64, 11, 4); L.Plat(70, 8, 4);
    L.Room(42, 99, 20, 30); L.Room(46, 49, 14, 19); L.Room(84, 87, 14, 19); L.Room(100, 107, 3, 30); L.Plat(100, 17, 3); L.Plat(104, 24, 4);
    L.Fill(54, 57, 29, 30, 1); L.Fill(66, 69, 28, 30, 1); L.Fill(78, 81, 29, 30, 1); L.Fill(100, 101, 29, 30, 1); L.water.Add(new[] { 42, 99, 238 });
    L.Room(108, 161, 20, 30); L.Acid(129, 132, 31, 33, 260); L.Fill(139, 148, 20, 24, 1);
    L.Room(150, 161, 3, 30); L.Plat(155, 28, 4); L.Plat(151, 25, 4); L.Plat(156, 22, 4); L.Plat(151, 19, 4); L.Plat(156, 16, 5); L.zones.Add(new[] { 150, 161 }); L.zones.Add(new[] { 100, 107 });
    L.Room(162, 199, 3, 13); L.Acid(176, 185, 14, 17, 132); L.Plat(178, 12, 3); L.Plat(182, 11, 3);
    for (int yo = 0; yo < 272; yo += 136) {
      foreach (int x in new[] { 6, 58, 118, 168 }) Bricks(c, x * 8, 24 + yo, 80, 88, BG);
      foreach (int x in new[] { 3, 29, 62, 88, 122, 136, 174, 196 }) { VPipe(c, x * 8, yo, yo + 136, BG); VFl(c, x * 8, 40 + yo, BG); VFl(c, x * 8, 96 + yo, BG); }
      HPipe(c, 0, 32 + yo, 200 * 8, BG); foreach (int x in new[] { 12, 24, 40, 52, 76, 96, 112, 144, 170, 190 }) HJ(c, x * 8, 32 + yo, BG);
      foreach (int x in new[] { 8, 64, 120, 172 }) Vent(c, x * 8, 64 + yo, BG);
    }
    Sign9(c, 11 * 8, 56, BG); Sign9(c, 170 * 8, 56, BG); Sign9(c, 124 * 8, 192, BG);
    OnFloor(L, 3, 3, (x, y) => Console(c, x, y, BG), 18, 92, 110, 188); Lamps(L, 14, 30, 36, 56, 66, 80, 94, 112, 126, 134, 154, 166, 180, 192);
    L.E("crawler", 29, 14); L.E("drone", 56, 6); L.E("i_hp", 72, 8); L.E("turret", 77, 3); L.E("sent", 80, 14); L.E("crawler", 94, 14);
    L.E("i_hp", 43, 31); L.E("sent", 68, 28); L.E("drone", 74, 23); L.E("i_w2", 79, 29); L.E("crawler", 90, 31);
    L.E("jet", 114, 31); L.E("jet", 118, 31, 70); L.E("sent", 125, 31); L.E("crawler", 136, 31); L.E("crawler", 145, 31); L.E("drone", 157, 9);
    L.E("sent", 171, 14); L.E("drone", 181, 5); L.E("i_hp", 187, 14); L.E("sent", 192, 14);
    OnFloor(L, 4, 5, (x, y) => { Door(c, x, y); L.E("door", x / 8, y / 8 + 5); }, 195);
    L.Cp(3, 14); L.Cp(62, 14); L.Cp(109, 31); L.Cp(134, 31); L.Cp(164, 14); PaintSolids(L); return L;
  }
  // Segunda parte do setor 1: canal inundado, poco, galeria dos jatos, subida, comportas e a arena da draga.
  static Level L1b() {
    var L = new Level(1, 240, "DRENAGEM"); L.part = 2; var c = L.main; Far1(L.far);
    L.Room(0, 61, 3, 13); L.Fill(17, 20, 12, 13, 1); L.Fill(27, 31, 11, 13, 1); L.water.Add(new[] { 9, 34, 102 }); L.Fill(35, 37, 12, 13, 1);
    L.Acid(44, 47, 14, 17, 132); L.Acid(53, 56, 14, 17, 132);
    L.Room(62, 71, 3, 30); L.Plat(62, 17, 4); L.Plat(68, 20, 4); L.Plat(62, 24, 4); L.Plat(68, 27, 4); L.zones.Add(new[] { 62, 71 });
    L.Room(72, 133, 20, 30); L.Fill(80, 83, 29, 30, 1); L.Acid(88, 97, 31, 33, 260); L.Plat(90, 29, 3); L.Plat(95, 29, 2); L.Fill(104, 111, 29, 30, 1); L.Fill(107, 111, 27, 28, 1); L.Plat(101, 28, 3);
    L.Room(134, 145, 3, 30); L.Plat(139, 28, 4); L.Plat(135, 25, 4); L.Plat(140, 22, 4); L.Plat(135, 19, 4); L.Plat(140, 16, 6); L.zones.Add(new[] { 134, 145 });
    L.Room(146, 187, 3, 13); L.Fill(152, 153, 12, 13, 1); L.Acid(160, 163, 14, 17, 132); L.Fill(168, 175, 3, 8, 1); L.Acid(178, 181, 14, 17, 132);
    L.Room(188, 197, 3, 30); L.Plat(188, 17, 4); L.Plat(194, 20, 4); L.Plat(188, 24, 4); L.Plat(194, 27, 4); L.zones.Add(new[] { 188, 197 });
    L.Room(198, 239, 20, 30); L.Acid(217, 221, 31, 33, 260); L.Acid(229, 233, 31, 33, 260);
    for (int yo = 0; yo < 272; yo += 136) {
      foreach (int x in new[] { 12, 78, 148, 200 }) Bricks(c, x * 8, 24 + yo, 80, 88, BG);
      foreach (int x in new[] { 6, 34, 58, 76, 100, 128, 156, 184, 206, 236 }) { VPipe(c, x * 8, yo, yo + 136, BG); VFl(c, x * 8, 40 + yo, BG); VFl(c, x * 8, 96 + yo, BG); }
      HPipe(c, 0, 32 + yo, 240 * 8, BG); foreach (int x in new[] { 10, 30, 48, 74, 92, 116, 144, 172, 196, 214, 228 }) HJ(c, x * 8, 32 + yo, BG);
      foreach (int x in new[] { 22, 50, 124, 166 }) Vent(c, x * 8, 64 + yo, BG);
    }
    Sign9(c, 80 * 8, 192, BG); Sign9(c, 150 * 8, 56, BG); Sign9(c, 202 * 8, 192, BG);
    OnFloor(L, 3, 3, (x, y) => Console(c, x, y, BG), 5, 74, 156, 206); Lamps(L, 4, 14, 24, 36, 50, 58, 76, 90, 102, 116, 128, 148, 158, 166, 178, 200, 212, 224, 235);
    L.E("i_hp", 6, 14); L.E("crawler", 14, 14); L.E("drone", 23, 5); L.E("crawler", 29, 11); L.E("sent", 41, 14); L.E("drone", 50, 5); L.E("turret", 59, 3);
    L.E("crawler", 77, 31); L.E("turret", 86, 20); L.E("i_en", 102, 28); L.E("sent", 109, 27); L.E("jet", 115, 31); L.E("jet", 119, 31, 47); L.E("jet", 123, 31, 94); L.E("sent", 130, 31); L.E("i_hp", 126, 31);
    L.E("drone", 140, 12); L.E("sent", 156, 14); L.E("drone", 166, 5); L.E("crawler", 170, 14); L.E("jet", 176, 14); L.E("turret", 184, 3);
    L.E("i_hp", 208, 31); L.E("i_en", 211, 31); L.E("draga", 231, 31);
    L.Cp(3, 14); L.Cp(39, 14); L.Cp(74, 31); L.Cp(113, 31); L.Cp(149, 14); L.Cp(166, 14); L.Cp(200, 31); PaintSolids(L); return L;
  }
  static Level L2() {
    var L = new Level(2, 220, "FUNDI}C~AO"); var c = L.main; Far2(L.far);
    L.Room(0, 83, 20, 30); L.Belt(20, 30, 31); L.Acid(54, 57, 31, 33, 260);
    L.Room(66, 84, 3, 30); L.Plat(68, 28, 5); L.Plat(75, 25, 5); L.Plat(68, 22, 5); L.Plat(75, 19, 5); L.Plat(68, 16, 5); L.Plat(76, 13, 5); L.zones.Add(new[] { 66, 84 });
    L.Room(85, 150, 3, 13); L.Belt(92, 102, 14); L.Room(112, 115, 14, 19); L.Room(124, 130, 14, 19);
    L.Room(100, 131, 20, 30); L.Plat(124, 28, 3); L.Plat(128, 25, 3); L.Plat(124, 22, 3); L.Plat(128, 19, 3); L.Plat(124, 16, 3); L.Plat(127, 14, 3);
    L.Room(151, 162, 3, 30); L.Plat(152, 17, 4); L.Plat(158, 20, 4); L.Plat(152, 24, 4); L.Plat(158, 27, 4); L.zones.Add(new[] { 151, 162 });
    L.Room(163, 219, 20, 30); L.Acid(168, 185, 31, 33, 260); L.Plat(170, 29, 4); L.Plat(176, 27, 4); L.Plat(182, 29, 3); L.Fill(190, 202, 20, 24, 1); L.Belt(192, 199, 31);
    for (int yo = 0; yo < 272; yo += 136) {
      foreach (int x in new[] { 2, 60, 118, 154, 204 }) for (int i = 0; i < 3; i++) for (int j = 0; j < 3; j++) Panel(c, (x + i * 4) * 8, 24 + yo + j * 32, 32, 32, BG);
      foreach (int x in new[] { 20, 36, 56, 78, 104, 134, 150, 184 }) Truss(c, x * 8, 24 + yo, 136 + yo, BG);
      foreach (int x in new[] { 24, 108, 172, 200 }) { VPipe(c, x * 8, yo, 136 + yo, BG); VFl(c, x * 8, 56 + yo, BG); }
      HPipe(c, 0, 32 + yo, 220 * 8, BG); foreach (int x in new[] { 30, 48, 70, 112, 146, 206 }) HJ(c, x * 8, 32 + yo, BG);
      foreach (int x in new[] { 3, 119, 205 }) Fan(c, x * 8, 56 + yo, BG);
    }
    OnFloor(L, 4, 6, (x, y) => Tank(c, x, y, BG), 12, 116, 136, 208); OnFloor(L, 3, 3, (x, y) => Console(c, x, y, BG), 8, 60, 88, 164); Lamps(L, 10, 32, 47, 62, 90, 106, 120, 138, 148, 166, 176, 186, 206, 216);
    L.E("crawler", 24, 31); L.E("crawler", 29, 31); L.E("press", 36, 20); L.E("press", 43, 20, 50); L.E("press", 50, 20, 100); L.E("sent", 62, 31);
    L.E("jet", 71, 22); L.E("turret", 81, 3); L.E("press", 97, 3); L.E("sent", 108, 14); L.E("drone", 119, 6); L.E("crawler", 121, 14); L.E("i_hp", 90, 14);
    L.E("i_w3", 102, 31); L.E("crawler", 110, 31); L.E("crawler", 118, 31); L.E("i_en", 122, 31); L.E("sent", 141, 14); L.E("press", 146, 3); L.E("jet", 154, 24, 40);
    L.E("drone", 178, 23); L.E("i_hp", 187, 31); L.E("turret", 196, 25); L.E("crawler", 197, 31); L.E("sent", 208, 31);
    OnFloor(L, 4, 5, (x, y) => { Door(c, x, y); L.E("door", x / 8, y / 8 + 5); }, 213);
    L.Cp(3, 31); L.Cp(64, 31); L.Cp(87, 14); L.Cp(133, 14); L.Cp(165, 31); L.Cp(188, 31); PaintSolids(L); return L;
  }
  static Level L3() {
    var L = new Level(5, 182, "N{UCLEO"); var c = L.main; Far3(L.far);
    L.Room(0, 64, 3, 13); L.Acid(15, 19, 14, 17, 132); L.Plat(16, 13, 2); L.Acid(31, 34, 14, 17, 132); L.Fill(35, 42, 12, 13, 1); L.Acid(43, 56, 14, 17, 132); L.Plat(45, 11, 3); L.Plat(49, 9, 3); L.Plat(53, 11, 3);
    L.Room(65, 74, 3, 30); L.Plat(65, 17, 4); L.Plat(71, 20, 4); L.Plat(65, 24, 4); L.Plat(71, 27, 4); L.zones.Add(new[] { 65, 74 });
    L.Room(75, 181, 20, 30); L.Acid(104, 117, 31, 33, 260); L.Plat(106, 29, 4); L.Plat(111, 27, 3); L.Plat(115, 29, 2); L.Fill(126, 138, 29, 30, 1); L.Fill(130, 134, 27, 28, 1); L.Plat(153, 27, 4);
    for (int yo = 0; yo < 272; yo += 136) {
      foreach (int x in new[] { 4, 34, 62, 88, 118, 136 }) for (int i = 0; i < 2; i++) for (int j = 0; j < 3; j++) Panel(c, (x + i * 4) * 8, 24 + yo + j * 32, 32, 32, BG);
      foreach (int x in new[] { 14, 44, 74, 100, 116, 148, 180 }) { VPipe(c, x * 8, yo, 136 + yo, BG); VFl(c, x * 8, 40 + yo, BG); VFl(c, x * 8, 80 + yo, BG); }
      HPipe(c, 0, 32 + yo, 148 * 8, BG); foreach (int x in new[] { 10, 24, 52, 70, 84, 98 }) HJ(c, x * 8, 32 + yo, BG);
      foreach (int x in new[] { 5, 89, 137 }) Fan(c, x * 8, 56 + yo, BG);
    }
    foreach (int x in new[] { 154, 166, 177 }) Truss(c, x * 8, 160, 272, BG); HPipe(c, 150 * 8, 160, 182 * 8, BG);
    OnFloor(L, 3, 3, (x, y) => Console(c, x, y, BG), 37, 78, 120); Lamps(L, 8, 26, 38, 60, 78, 92, 120, 128, 142, 160, 172);
    L.E("arc", 11, 3); L.E("arc", 24, 3, 60); L.E("stalk", 28, 3); L.E("sent", 40, 12); L.E("drone", 50, 5); L.E("turret", 61, 3); L.E("i_hp", 59, 14);
    L.E("press", 82, 20); L.E("stalk", 89, 20); L.E("arc", 94, 20); L.E("sent", 99, 31); L.E("drone", 111, 22); L.E("i_hp", 119, 31); L.E("arc", 123, 20, 40); L.E("stalk", 132, 20); L.E("turret", 139, 20); L.E("sent", 143, 31);
    L.E("i_hp", 148, 31); L.E("stalk", 156, 20); L.E("sent", 163, 31); L.E("arc", 169, 20);
    OnFloor(L, 4, 5, (x, y) => { Door(c, x, y); L.E("door", x / 8, y / 8 + 5); }, 175);
    L.Cp(3, 14); L.Cp(36, 12); L.Cp(58, 14); L.Cp(76, 31); L.Cp(120, 31); L.Cp(147, 31); PaintSolids(L); return L;
  }

  // Setor 2, parte 2: esteira sob prensas, subida, ponte, descida, lagoa de metal e a arena do cadinho.
  static Level L2b() {
    var L = new Level(2, 240, "FUNDI}C~AO"); L.part = 2; var c = L.main; Far2(L.far);
    L.Room(0, 58, 20, 30); L.Belt(10, 25, 31); L.Acid(36, 45, 31, 33, 260); L.Plat(38, 29, 3); L.Plat(43, 29, 2);
    L.Room(59, 70, 3, 30); L.Plat(65, 28, 5); L.Plat(60, 25, 5); L.Plat(65, 22, 5); L.Plat(60, 19, 5); L.Plat(65, 16, 6); L.zones.Add(new[] { 59, 70 });
    L.Room(71, 132, 3, 13); L.Belt(78, 91, 14); L.Acid(97, 100, 14, 17, 132); L.Fill(118, 121, 12, 13, 1);
    L.Room(133, 144, 3, 30); L.Plat(134, 17, 4); L.Plat(140, 20, 4); L.Plat(134, 24, 4); L.Plat(140, 27, 4); L.zones.Add(new[] { 133, 144 });
    L.Room(145, 239, 20, 30); L.Acid(152, 165, 31, 33, 260); L.Plat(154, 29, 3); L.Plat(159, 27, 3); L.Plat(163, 29, 2); L.Belt(172, 187, 31); L.Plat(213, 28, 4); L.Plat(219, 28, 3);
    for (int yo = 0; yo < 272; yo += 136) {
      foreach (int x in new[] { 2, 46, 76, 118, 146, 206 }) for (int i = 0; i < 3; i++) for (int j = 0; j < 3; j++) Panel(c, (x + i * 4) * 8, 24 + yo + j * 32, 32, 32, BG);
      foreach (int x in new[] { 20, 36, 60, 92, 104, 134, 164, 184, 198, 222 }) Truss(c, x * 8, 24 + yo, 136 + yo, BG);
      foreach (int x in new[] { 28, 72, 112, 172, 230 }) { VPipe(c, x * 8, yo, 136 + yo, BG); VFl(c, x * 8, 56 + yo, BG); }
      HPipe(c, 0, 32 + yo, 240 * 8, BG); foreach (int x in new[] { 14, 40, 70, 96, 130, 160, 194 }) HJ(c, x * 8, 32 + yo, BG);
      foreach (int x in new[] { 3, 119, 207 }) Fan(c, x * 8, 56 + yo, BG);
    }
    OnFloor(L, 4, 6, (x, y) => Tank(c, x, y, BG), 28, 104, 148, 200); OnFloor(L, 3, 3, (x, y) => Console(c, x, y, BG), 5, 52, 74, 168); Lamps(L, 6, 18, 32, 46, 56, 74, 86, 102, 116, 128, 148, 158, 170, 182, 196, 212, 224, 234);
    L.E("i_hp", 7, 31); L.E("press", 13, 20); L.E("press", 19, 20, 50); L.E("press", 25, 20, 100); L.E("crawler", 31, 31); L.E("drone", 48, 23); L.E("sent", 52, 31);
    L.E("jet", 66, 22, 30); L.E("turret", 68, 3); L.E("crawler", 84, 14); L.E("press", 89, 3); L.E("drone", 99, 5); L.E("sent", 107, 14); L.E("press", 111, 3); L.E("press", 115, 3, 60); L.E("i_en", 120, 12); L.E("sent", 128, 14);
    L.E("turret", 141, 3); L.E("drone", 157, 22); L.E("i_hp", 160, 27); L.E("press", 174, 20); L.E("press", 180, 20, 75); L.E("crawler", 178, 31); L.E("sent", 191, 31); L.E("turret", 199, 20); L.E("i_hp", 206, 31); L.E("i_en", 208, 31); L.E("cadinho", 232, 31);
    L.Cp(3, 31); L.Cp(34, 31); L.Cp(56, 31); L.Cp(73, 14); L.Cp(103, 14); L.Cp(147, 31); L.Cp(169, 31); L.Cp(202, 31); PaintSolids(L); return L;
  }
  // Setor 3, parte 2: ponte de vento, descida, galeria com vento contra e a favor, coluna de subida e a arena da turbina.
  static Level LVentB() {
    var L = new Level(3, 240, "VENTILA}C~AO"); L.part = 2; var c = L.main; FarV(L.far);
    L.Room(0, 50, 3, 13); L.Acid(14, 23, 14, 17, 132); L.Wind(14, 23, 8, 17, 0, 34); L.Wind(30, 42, 3, 13, 50, 0); L.Fill(36, 38, 12, 13, 1);
    L.Room(51, 60, 3, 30); L.Plat(51, 17, 4); L.Plat(57, 21, 4); L.Plat(51, 26, 4); L.Wind(51, 60, 12, 28, 0, 11); L.zones.Add(new[] { 51, 60 });
    L.Room(61, 140, 20, 30); L.Acid(72, 75, 31, 33, 260); L.Wind(66, 80, 20, 33, -30, 0); L.Fill(86, 88, 29, 30, 1); L.Wind(100, 103, 22, 30, 0, 34); L.Fill(104, 114, 25, 30, 1); L.Acid(121, 125, 31, 33, 260); L.Wind(117, 129, 20, 33, 45, 0);
    L.Room(141, 152, 3, 30); L.Fill(149, 152, 22, 30, 1); L.Plat(145, 20, 4); L.Wind(141, 144, 19, 30, 0, 34); L.Wind(149, 152, 7, 21, 0, 34); L.zones.Add(new[] { 141, 152 });
    L.Room(153, 239, 3, 13); L.Acid(163, 176, 14, 17, 132); L.Wind(163, 176, 10, 17, 0, 34); L.Fill(169, 171, 3, 5, 1); L.Wind(184, 196, 3, 13, -50, 0); L.Fill(190, 191, 12, 13, 1);
    for (int yo = 0; yo < 272; yo += 136) {
      foreach (int x in new[] { 2, 26, 62, 90, 128, 154, 178, 214 }) for (int i = 0; i < 2; i++) Louver(c, (x + i * 6) * 8, 72 + yo, 48, 32, BG);
      Duct(c, 0, 40 + yo, 240 * 8, BG);
      foreach (int x in new[] { 24, 46, 78, 104, 142, 168, 200, 232 }) { VPipe(c, x * 8, yo, 136 + yo, BG); VFl(c, x * 8, 32 + yo, BG); VFl(c, x * 8, 64 + yo, BG); }
    }
    OnFloor(L, 3, 3, (x, y) => Console(c, x, y, BG), 5, 64, 132, 156, 204); Lamps(L, 8, 26, 34, 46, 64, 84, 96, 118, 132, 158, 180, 198, 212, 224, 236);
    foreach (var f in new[] { new[] { 18, 8, 22 }, new[] { 56, 14, 26 }, new[] { 83, 26, 22 }, new[] { 112, 22, 16 }, new[] { 146, 15, 26 }, new[] { 172, 8, 20 } }) L.E("fan", f[0], f[1], f[2]);
    L.E("i_hp", 7, 14); L.E("crawler", 10, 14); L.E("mine", 19, 5); L.E("sent", 28, 14); L.E("mine", 40, 6); L.E("crawler", 46, 14); L.E("turret", 54, 3); L.E("mine", 58, 14);
    L.E("sent", 79, 31); L.E("mine", 90, 25); L.E("crawler", 95, 31); L.E("i_en", 98, 31); L.E("sent", 111, 25); L.E("turret", 118, 20); L.E("mine", 123, 24); L.E("i_hp", 131, 31); L.E("sent", 136, 31);
    L.E("mine", 146, 15); L.E("mine", 151, 8); L.E("mine", 167, 7); L.E("mine", 174, 8); L.E("sent", 181, 14); L.E("crawler", 194, 14); L.E("mine", 199, 7); L.E("i_hp", 206, 14); L.E("i_en", 208, 14); L.E("turbina", 230, 8);
    L.Cp(3, 14); L.Cp(26, 14); L.Cp(48, 14); L.Cp(63, 31); L.Cp(83, 31); L.Cp(117, 31); L.Cp(138, 31); L.Cp(156, 14); L.Cp(179, 14); L.Cp(202, 14); PaintSolids(L); return L;
  }
  // Setor 4, parte 2: corredores, uma descida e o poco da tecela. As linhas 17-33 guardam as paredes do poco, como na parte 1.
  static Level LElevB() {
    var L = new Level(4, 240, "ELEVADOR"); L.part = 2; var c = L.main; FarE(L.far);
    L.Room(0, 239, 3, 13); L.Acid(27, 30, 14, 16, 132); L.Acid(56, 60, 14, 16, 132); L.Acid(151, 154, 14, 16, 132); L.Acid(170, 174, 14, 16, 132);
    L.Fill(18, 19, 12, 13, 1); L.Fill(43, 48, 12, 13, 1); L.Fill(45, 46, 10, 11, 1); L.Fill(160, 163, 12, 13, 1); L.Fill(184, 185, 12, 13, 1);
    for (int k = 0; k < 3; k++) Poco(L, k);
    foreach (int x in new[] { 90 }) { L.Room(x, x + 29, 0, 16); L.Fill(x, x + 1, 0, 2, 1); L.Fill(x, x + 3, 14, 16, 1); L.Fill(x + 26, x + 29, 14, 16, 1); L.Fill(x + 28, x + 29, 0, 2, 1); L.Fill(x + 4, x + 25, 14, 15, 1); L.rides.Add(new[] { x }); L.pits.Add(new[] { x, x + 29, 138, 1 }); }
    L.Room(212, 237, 0, 2);
    foreach (int x in new[] { 2, 34, 66, 122, 138, 178, 194, 214, 226 }) for (int i = 0; i < 2; i++) for (int j = 0; j < 2; j++) Panel(c, (x + i * 4) * 8, 48 + j * 32, 32, 32, BG);
    foreach (var q in new[] { new[] { 0, 90 }, new[] { 120, 210 } }) { Beam(c, q[0] * 8, 24, q[1] * 8, BG); HPipe(c, q[0] * 8, 40, q[1] * 8, BG); }
    foreach (int x in new[] { 12, 28, 60, 76, 132, 156, 188, 204 }) { VPipe(c, x * 8, 40, 136, BG); VFl(c, x * 8, 72, BG); }
    OnFloor(L, 3, 3, (x, y) => Console(c, x, y, BG), 7, 64, 86, 126, 202); Lamps(L, 9, 24, 36, 52, 66, 82, 122, 138, 148, 166, 180, 198);
    L.E("i_hp", 6, 14); L.E("crawler", 13, 14); L.E("guard", 23, 14); L.E("drone", 32, 6); L.E("sent", 38, 14); L.E("turret", 50, 3); L.E("i_en", 45, 10); L.E("drone", 58, 5); L.E("guard", 66, 14); L.E("sent", 74, 14); L.E("i_hp", 82, 14);
    L.E("i_en", 124, 14); L.E("crawler", 133, 14); L.E("guard", 141, 14); L.E("drone", 153, 5); L.E("sent", 161, 12); L.E("turret", 167, 3); L.E("drone", 172, 6); L.E("crawler", 180, 14); L.E("guard", 192, 14); L.E("i_hp", 205, 14); L.E("i_en", 208, 14); L.E("tecela", 228, 6);
    L.Cp(3, 14); L.Cp(33, 14); L.Cp(63, 14); L.Cp(84, 14); L.Cp(123, 14); L.Cp(147, 14); L.Cp(177, 14); L.Cp(200, 14); PaintSolids(L);
    foreach (var b in new[] { new[] { 18, 12 }, new[] { 43, 12 }, new[] { 45, 12 }, new[] { 47, 12 }, new[] { 45, 10 }, new[] { 160, 12 }, new[] { 162, 12 }, new[] { 184, 12 } }) Box(c, b[0] * 8, b[1] * 8);
    Cabine(c, 94); return L;
  }
  // Setor 5, parte 2: arcos em sequencia, fosso largo, descida, prensas e a arena da escavadeira.
  static Level L3b() {
    var L = new Level(5, 240, "N{UCLEO"); L.part = 2; var c = L.main; Far3(L.far);
    L.Room(0, 79, 3, 13); L.Fill(20, 25, 12, 13, 1); L.Acid(33, 36, 14, 17, 132); L.Acid(44, 57, 14, 17, 132); L.Plat(46, 12, 3); L.Plat(51, 10, 3); L.Plat(55, 12, 2);
    L.Room(80, 89, 3, 30); L.Plat(80, 17, 4); L.Plat(86, 20, 4); L.Plat(80, 24, 4); L.Plat(86, 27, 4); L.zones.Add(new[] { 80, 89 });
    L.Room(90, 239, 20, 30); L.Acid(103, 106, 31, 33, 260); L.Fill(114, 124, 29, 30, 1); L.Fill(118, 121, 27, 28, 1); L.Acid(134, 147, 31, 33, 260); L.Plat(136, 29, 3); L.Plat(141, 27, 3); L.Plat(145, 29, 2); L.Fill(166, 172, 20, 24, 1); L.Acid(182, 185, 31, 33, 260); L.Plat(211, 27, 4);
    for (int yo = 0; yo < 272; yo += 136) {
      foreach (int x in new[] { 4, 38, 62, 92, 124, 150, 188 }) for (int i = 0; i < 2; i++) for (int j = 0; j < 3; j++) Panel(c, (x + i * 4) * 8, 24 + yo + j * 32, 32, 32, BG);
      foreach (int x in new[] { 14, 48, 74, 104, 136, 164, 204 }) { VPipe(c, x * 8, yo, 136 + yo, BG); VFl(c, x * 8, 40 + yo, BG); VFl(c, x * 8, 80 + yo, BG); }
      HPipe(c, 0, 32 + yo, 206 * 8, BG); foreach (int x in new[] { 10, 24, 52, 70, 84, 98 }) HJ(c, x * 8, 32 + yo, BG);
      foreach (int x in new[] { 5, 93, 189 }) Fan(c, x * 8, 56 + yo, BG);
    }
    foreach (int x in new[] { 212, 224, 235 }) Truss(c, x * 8, 160, 272, BG); HPipe(c, 208 * 8, 160, 240 * 8, BG);
    OnFloor(L, 3, 3, (x, y) => Console(c, x, y, BG), 28, 66, 110, 176); Lamps(L, 6, 22, 38, 60, 76, 94, 110, 126, 142, 156, 176, 194, 210, 222, 234);
    L.E("i_hp", 6, 14); L.E("arc", 12, 3); L.E("arc", 17, 3, 65); L.E("sent", 23, 12); L.E("arc", 40, 3, 30); L.E("drone", 51, 5); L.E("stalk", 61, 3); L.E("turret", 67, 3); L.E("sent", 72, 14); L.E("i_en", 76, 14);
    L.E("stalk", 95, 20); L.E("arc", 100, 20); L.E("sent", 110, 31); L.E("turret", 119, 20); L.E("arc", 126, 20); L.E("arc", 130, 20, 65); L.E("drone", 141, 22); L.E("i_hp", 142, 27); L.E("press", 153, 20); L.E("press", 158, 20, 50); L.E("press", 163, 20, 100); L.E("crawler", 169, 31);
    L.E("stalk", 178, 20); L.E("guard", 192, 31); L.E("arc", 197, 20); L.E("i_hp", 203, 31); L.E("i_en", 205, 31); L.E("boss", 230, 31);
    L.Cp(3, 14); L.Cp(27, 14); L.Cp(42, 14); L.Cp(59, 14); L.Cp(92, 31); L.Cp(112, 31); L.Cp(132, 31); L.Cp(150, 31); L.Cp(174, 31); L.Cp(201, 31); PaintSolids(L); return L;
  }

  // ---------------------------------------------------------------- SAIDA
  static string Lst(List<int[]> l) { var s = new StringBuilder(); foreach (var p in l) s.Append("{" + string.Join(",", p) + "},"); return s.ToString(); }
  static byte[] Tile(Cv c, int x, int y) { var b = new byte[32]; for (int j = 0; j < 8; j++) for (int i = 0; i < 4; i++) b[j * 4 + i] = (byte)(c.Get(x + i * 2, y + j) | c.Get(x + i * 2 + 1, y + j) << 4); return b; }
  static readonly string PAL = "0000000a141c20305c3c68b07cb8e8f4f4f4581020b83028f07830f8d870103830286c5c78b09c30303c7c7c84ff00ff";
  /* capa do cartucho: PNG de 240x136, cada ponto vai para a cor mais proxima da paleta */
  public static string CoverFile = "";
  static byte[] Cover(byte[] pal) {
    var d = new byte[16320]; using (var b = new Bitmap(CoverFile)) {
      if (b.Width != 240 || b.Height != 136) throw new Exception("a capa precisa ter 240x136 pontos");
      for (int y = 0; y < 136; y++) for (int x = 0; x < 240; x++) {
        var q = b.GetPixel(x, y); int best = 0, bd = int.MaxValue;
        for (int i = 0; i < 16; i++) { int r = q.R - pal[i * 3], g = q.G - pal[i * 3 + 1], l = q.B - pal[i * 3 + 2], e = r * r + g * g + l * l; if (e < bd) { bd = e; best = i; } }
        int n = y * 240 + x; d[n >> 1] |= (byte)(best << ((n & 1) * 4));
      }
    } return d;
  }
  static void Chunk(List<byte> o, int type, int bank, byte[] d) { int n = d.Length; if (type != 5) while (n > 0 && d[n - 1] == 0) n--; o.Add((byte)(type | bank << 5)); o.Add((byte)n); o.Add((byte)(n >> 8)); o.Add(0); for (int i = 0; i < n; i++) o.Add(d[i]); }
  static string Hx(byte[] b, int o, int n, bool flip) { var s = new StringBuilder(); for (int i = 0; i < n; i++) { string h = b[o + i].ToString("x2"); s.Append(flip ? "" + h[1] + h[0] : h); } return s.ToString(); }
  static void Sect(StringBuilder s, string tag, byte[] d, int stride, bool flip) { s.Append("-- <" + tag + ">\n"); for (int i = 0; i * stride < d.Length; i++) { bool z = true; for (int k = 0; k < stride; k++) if (d[i * stride + k] != 0) z = false; if (!z) s.Append("-- " + i.ToString("000") + ":" + Hx(d, i * stride, stride, flip) + "\n"); } s.Append("-- </" + tag + ">\n\n"); }
  static Color[] Cols() { var r = new Color[16]; for (int i = 0; i < 16; i++) r[i] = Color.FromArgb(Convert.ToInt32(PAL.Substring(i * 6, 2), 16), Convert.ToInt32(PAL.Substring(i * 6 + 2, 2), 16), Convert.ToInt32(PAL.Substring(i * 6 + 4, 2), 16)); r[15] = Color.FromArgb(70, 74, 96); return r; }
  static void Png(Cv c, string f, int k) { var cs = Cols(); var b = new Bitmap(c.w * k, c.h * k); using (var g = Graphics.FromImage(b)) for (int y = 0; y < c.h; y++) for (int x = 0; x < c.w; x++) using (var br = new SolidBrush(cs[c.Get(x, y)])) g.FillRectangle(br, x * k, y * k, k, k); b.Save(f); }

  public static string Run(string src, string outDir, string prev, string extra, string name) {
    order.Clear(); spr.Clear(); Sprites();
    var log = new StringBuilder(); var data = new StringBuilder();
    // Um banco por setor: blocos, sprites, mapa e flags. O banco 0 (setor 1) serve tambem a tela de titulo.
    // Os sprites comuns ficam no mesmo lugar em todos os bancos; o chefe de cada setor entra depois deles.
    const int NB = 5; var sprB = new byte[NB][]; var tilB = new byte[NB][]; var map = new byte[NB][]; var flg = new byte[NB][];
    for (int b = 0; b < NB; b++) { sprB[b] = new byte[8192]; tilB[b] = new byte[8192]; map[b] = new byte[240 * 136]; flg[b] = new byte[512]; }
    var ids = new Dictionary<string, int>(); data.Append("SP={\n");
    for (int b = -1; b < NB; b++) {
      var dic = b < 0 ? ids : new Dictionary<string, int>(ids); bool usou = false;
      foreach (var n in order) {
        int dono; if (!bossBank.TryGetValue(n, out dono)) dono = -1; if (dono != b) continue; usou = true;
        var c = spr[n]; data.Append(n + "={" + c.w + ",{");
        for (int y = 0; y < c.h; y += 8) for (int x = 0; x < c.w; x += 8) {
          var t = Tile(c, x, y); string k = Convert.ToBase64String(t); bool empty = true; foreach (var q in t) if (q != 0xff) empty = false; if (empty) continue;
          int id; if (!dic.TryGetValue(k, out id)) { id = dic.Count; dic[k] = id; if (id < 256) for (int g = b < 0 ? 0 : b; g <= (b < 0 ? NB - 1 : b); g++) Array.Copy(t, 0, sprB[g], id * 32, 32); } data.Append((id + 256) + "," + x + "," + y + ",");
        }
        data.Append("}},\n");
      }
      if (b < 0 || usou) log.AppendLine("sprites" + (b < 0 ? " comuns" : " com o chefe " + (b + 1)) + ": " + dic.Count + "/256");
    }
    var lv = new[] { L1(), L1b(), L2(), L2b(), LVent(), LVentB(), LElev(), LElevB(), L3(), L3b() }; var tids = new Dictionary<string, int>[NB]; data.Append("}\nLV={\n");
    { var bl = new byte[32]; for (int i = 0; i < 32; i++) bl[i] = 0xff; for (int b = 0; b < NB; b++) { tids[b] = new Dictionary<string, int>(); tids[b]["0" + Convert.ToBase64String(bl)] = 0; Array.Copy(bl, 0, tilB[b], 0, 32); } }
    for (int n = 0; n < lv.Length; n++) {
      var L = lv[n]; int bk = L.n - 1, li = L.part - 1; var tid = tids[bk];
      for (int band = 0; band < 2; band++) for (int y = 0; y < (band == 0 ? 34 : 17); y++) for (int x = 0; x < (band == 0 ? L.w : 60); x++) {
        var t = Tile(band == 0 ? L.main : L.far, x * 8, y * 8); int f = band == 0 ? L.s[x, y] : 0;
        string k = f + Convert.ToBase64String(t); int id; if (!tid.TryGetValue(k, out id)) { id = tid.Count; tid[k] = id; if (id < 256) { Array.Copy(t, 0, tilB[bk], id * 32, 32); flg[bk][id] = (byte)f; } }
        map[bk][((band == 0 ? li * 34 : 102) + y) * 240 + x] = (byte)id;
      }
      log.AppendLine("setor " + L.n + " parte " + L.part + ": " + tid.Count + "/256 blocos no banco " + bk);
      string rd = ""; foreach (var q in L.rides) rd += q[0] + ",";
      data.Append("{n=" + L.n + ",pt=" + L.part + ",wind={" + Lst(L.wind) + "},rides={" + rd + "},w=" + L.w + ",y0=" + li * 34 + ",f0=0,name=\"" + L.name + "\",cps={" + Lst(L.cps) + "},pits={" + Lst(L.pits) + "},water={" + Lst(L.water) + "},zones={" + Lst(L.zones) + "},e={\n");
      foreach (var e in L.e) data.Append("{\"" + e.t + "\"," + e.x + "," + e.y + "," + e.a + "},"); data.Append("}},\n");
    }
    data.Append("}\n");
    string code = src.Replace("--@DATA@", data.ToString()).Replace("--@EXTRA@", extra).Replace("\r", "");
    var cb = Encoding.ASCII.GetBytes(code); log.AppendLine("codigo: " + cb.Length + "/65535"); foreach (char ch in code) if (ch > 126) { log.AppendLine("AVISO: caractere nao ASCII"); break; }
    var pal = new byte[48]; for (int i = 0; i < 48; i++) pal[i] = Convert.ToByte(PAL.Substring(i * 2, 2), 16);
    var o = new List<byte>(); for (int b = 0; b < NB; b++) { Chunk(o, 1, b, tilB[b]); Chunk(o, 2, b, sprB[b]); Chunk(o, 4, b, map[b]); Chunk(o, 6, b, flg[b]); } Chunk(o, 12, 0, pal); byte[] cov = CoverFile != "" ? Cover(pal) : null; if (cov != null) { Chunk(o, 18, 0, cov); log.AppendLine("capa: ok"); } if (cb.Length <= 65535) Chunk(o, 5, 0, cb); else { var c1 = new byte[65000]; var c0 = new byte[cb.Length - 65000]; Array.Copy(cb, c1, 65000); Array.Copy(cb, 65000, c0, 0, c0.Length); Chunk(o, 5, 0, c0); Chunk(o, 5, 1, c1); log.AppendLine("AVISO: codigo dividido em dois bancos"); }
    File.WriteAllBytes(Path.Combine(outDir, name + ".tic"), o.ToArray());
    var s = new StringBuilder(code); s.Append("\n"); for (int b = 0; b < NB; b++) { string z = b == 0 ? "" : "" + b; Sect(s, "TILES" + z, tilB[b], 32, true); Sect(s, "SPRITES" + z, sprB[b], 32, true); Sect(s, "MAP" + z, map[b], 240, true); Sect(s, "FLAGS" + z, flg[b], 256, true); } if (cov != null) Sect(s, "SCREEN", cov, 120, true); Sect(s, "PALETTE", pal, 48, false);
    File.WriteAllText(Path.Combine(outDir, name + ".lua"), s.ToString(), new UTF8Encoding(false));
    if (prev != "") {
      var sh = new Cv(240, 420); int px = 2, py = 2, rh = 0; foreach (var n in order) { var c = spr[n]; if (px + c.w > 238) { px = 2; py += rh + 2; rh = 0; } sh.Blit(c, px, py); px += c.w + 2; rh = Math.Max(rh, c.h); } Png(sh, Path.Combine(prev, "sprites.png"), 5);
      for (int i = 0; i < lv.Length; i++) { var a = new Cv(960, 272 * 2 + 4); for (int k = 0; k < 2; k++) for (int y = 0; y < 272; y++) for (int x = 0; x < 960; x++) { if (k * 960 + x >= lv[i].w * 8) continue; int m = lv[i].main.Get(k * 960 + x, y); a.Set(x, k * 276 + y, m == 15 ? lv[i].far.Get(x % 480, y % 136) : m); } Png(a, Path.Combine(prev, "setor" + lv[i].n + "-parte" + lv[i].part + ".png"), 2); }
    }
    return log.ToString();
  }
}

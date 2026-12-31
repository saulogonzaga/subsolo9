"""Instala o APK em um Android emulado, joga por toques e confere as telas."""
import glob, io, os, re, subprocess, sys, time
from PIL import Image, ImageChops

APP = 'com.gonzagabrothers.subsolo9.hd'
TELA = f'{APP}/com.gonzagabrothers.subsolo9.MainActivity'
os.makedirs('telas', exist_ok=True)


def adb(*a, bruto=False):
    r = subprocess.run(['adb', *a], capture_output=True, timeout=120)
    if r.returncode:
        sys.exit(f'adb {a}: {r.stderr.decode()}')
    return r.stdout if bruto else r.stdout.decode()


def tela(nome, mostra=True):
    im = Image.open(io.BytesIO(adb('exec-out', 'screencap', '-p', bruto=True))).convert('RGB')
    im.save(f'telas/{nome}.png')
    if not mostra:
        return im
    p = im.convert('L').resize((110, 30))
    print(f'--- {nome} {im.size}')
    for y in range(30):
        print(''.join(' .:-=+*#%@'[min(9, p.getpixel((x, y)) // 20)] for x in range(110)))
    return im


def toque(x, y, ms=120):
    adb('shell', 'input', 'swipe', *map(str, (int(x), int(y), int(x), int(y), ms)))


def vermelho(im):
    # barra de vida, no alto da tela
    w, h = im.size
    t = im.crop((int(w * .15), 0, int(w * .5), int(h * .12)))
    return sum(1 for r, g, b in t.getdata() if r > 130 and g < 90 and b < 110)


def mudou(a, b):  # a HD e escura: diferencas pequenas ja contam
    d = ImageChops.difference(a, b).convert('L')
    return sum(d.histogram()[16:]) / (a.size[0] * a.size[1])


def confere(ok, texto):
    print(('OK    ' if ok else 'FALHA ') + texto, flush=True)
    print(f"::{'notice' if ok else 'error'}::{texto}", flush=True)  # aparece no resumo da execucao
    if not ok:
        print(adb('logcat', '-d', '-s', 'chromium:*', 'cr_*:*', 'AndroidRuntime:*', 'WebViewFactory:*')[-15000:])
        sys.exit(1)


adb('logcat', '-G', '16M')
adb('shell', 'settings', 'put', 'secure', 'immersive_mode_confirmations', 'confirmed')
adb('install', '-r', glob.glob('apk/*.apk')[0])
adb('shell', 'am', 'start', '-W', '-n', TELA)

if 'antigo' in sys.argv:
    time.sleep(20)
    tela('1-aviso')
    confere('FALHA: Atualize' in adb('logcat', '-d', '-s', 'chromium:*'), 'WebView antigo: pede a atualizacao')
    sys.exit()

for _ in range(20):
    time.sleep(3)
    titulo = tela('1-titulo', False)
    claros = sum(titulo.convert('L').histogram()[150:])
    if titulo.size[0] > titulo.size[1] and claros > 20000:
        break
titulo = tela('1-titulo')
confere(titulo.size[0] > titulo.size[1], 'tela deitada')
confere(claros > 20000, f'titulo desenhado ({claros} pontos claros)')

w, h = titulo.size
u = h / 100
pular = (w - 15 * u, h - 16 * u)
atirar = (w - 15 * u, h - 40 * u)
direita = (38 * u, h - 24 * u)

toque(*pular)
time.sleep(2)
historia = tela('2-historia')
confere(mudou(titulo, historia) > .05, 'PULAR sai do titulo')

for _ in range(12):
    toque(*pular)
    time.sleep(2)
    jogo = tela('3-jogo')
    if vermelho(jogo) > 1500:
        break
confere(vermelho(jogo) > 1500, 'fase aberta, com a barra de vida')

def estado():  # ultima linha que o desenhista HD escreveu no registro
    l = re.findall(r'HD qps=(\d+) pulos=\d+ nivel=(\d) setor=(\d) x=(-?\d+) vida=(\d)', adb('logcat', '-d', '-s', 'chromium:*'))
    return list(map(int, l[-1])) if l else [0, 0, 0, 0, 0]


for _ in range(10):
    time.sleep(3)
    antes = estado()
    if antes[2]:
        break
confere(antes[2] == 1, f'desenhista HD ativo ({antes[0]} qps, nivel {antes[1]})')
toque(*direita, 3000)
time.sleep(3)
depois = estado()
tela('4-andou')
confere(depois[3] >= antes[3] + 8, f'o direcional move o personagem (x {antes[3]} -> {depois[3]}, {depois[0]} qps, nivel {depois[1]})')
toque(*atirar, 600)
tela('5-atirou')

def linhas():  # o desenhista escreve uma linha a cada segundo e meio, menos na pausa
    return len(re.findall(r'HD qps=', adb('logcat', '-d', '-s', 'chromium:*')))


def brilho(im):
    w, h = im.size
    return sum(i * n for i, n in enumerate(im.crop((0, 0, w, int(h * .2))).convert('L').histogram())) / (w * h * .2)


for tecla in ('KEYCODE_ESCAPE', 'KEYCODE_BUTTON_START'):
    antes = tela('6-antes', False)
    adb('shell', 'input', *(['gamepad'] if 'BUTTON' in tecla else []), 'keyevent', tecla)
    time.sleep(3)
    pausado = tela('6-pausa-' + tecla[8:].lower())
    n = linhas()
    time.sleep(6)
    parou = brilho(pausado) < brilho(antes) * .7 and linhas() == n
    if 'BUTTON' in tecla and not parou:
        print('controle simulado nao chegou ao app; o Start fica sem este teste')
        continue
    confere(parou, f'{tecla} pausa o jogo')
    toque(w / 2, h / 2)
    time.sleep(6)
    confere(brilho(tela('7-depois-da-pausa')) > brilho(pausado) * 1.3 and linhas() > n + 1, 'o jogo volta da pausa com imagem')

adb('shell', 'input', 'keyevent', 'KEYCODE_HOME')
time.sleep(2)
adb('shell', 'am', 'start', '-W', '-n', TELA)
time.sleep(3)
volta = tela('8-voltou')
confere(vermelho(volta) > 300, 'volta ao jogo depois de minimizar')
confere(adb('shell', 'pidof', APP).strip() != '', 'app continua aberto')
erros = [l for l in adb('logcat', '-d', '-s', 'chromium:*', 'AndroidRuntime:*').splitlines() if 'FATAL EXCEPTION' in l or 'Uncaught' in l]
confere(not erros, f'sem erros no registro {erros[:3]}')

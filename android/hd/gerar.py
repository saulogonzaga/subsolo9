"""Junta hd.lua ao cartucho original: python gerar.py subsolo9.tic saida.tic
O jogo e o mesmo; so saem os comentarios, para o codigo caber em um banco."""
import os, re, sys

b = open(sys.argv[1], 'rb').read()
blocos, i = [], 0
while i < len(b):
    n = b[i + 1] | b[i + 2] << 8
    if b[i] & 31 == 5 and n == 0: n = 65536
    blocos.append((b[i], b[i + 4:i + 4 + n])); i += 4 + n
# o codigo pode ocupar mais de um banco: o TIC-80 junta do ultimo para o primeiro
cod = b''.join(d for t, d in sorted((b for b in blocos if b[0] & 31 == 5), reverse=True))
hd = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'hd.lua'), encoding='ascii').read()
linhas = (cod.decode('ascii') + '\n' + hd).replace('\r', '').split('\n')
cab = linhas[:5]  # titulo, autor, descricao, linguagem e id do recorde
assert 'saveid' in cab[4]
resto = [re.sub(r'\s+-- [^"\']*$', '', l.strip()) for l in linhas[5:]]
novo = '\n'.join(cab + [l for l in resto if l and not l.startswith('--')]).encode('ascii')
partes = [(5, novo)] if len(novo) <= 65535 else [(5, novo[65000:]), (5 | 1 << 5, novo[:65000])]
assert len(novo) <= 130000, f'codigo grande demais: {len(novo)}'
with open(sys.argv[2], 'wb') as f:
    for t, d in [b for b in blocos if b[0] & 31 != 5] + partes:
        f.write(bytes([t, len(d) & 255, len(d) >> 8, 0]) + d)
print('codigo HD:', len(novo), 'em', len(partes), 'banco(s)')

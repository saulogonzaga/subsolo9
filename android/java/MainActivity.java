package com.gonzagabrothers.subsolo9;

import android.app.Activity;
import android.graphics.Color;
import android.os.Build;
import android.os.Bundle;
import android.view.KeyEvent;
import android.view.View;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import android.view.WindowManager;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.Toast;

import java.io.ByteArrayInputStream;
import java.io.IOException;

/** Tela unica: o cartucho roda no motor do TIC-80, todo servido de dentro do app. */
public class MainActivity extends Activity {
    // dominio reservado pelo Android para arquivos do proprio app; nada sai para a rede
    private static final String ORIGEM = "appassets.androidplatform.net";
    private WebView tela;
    private long ultimoVoltar;

    @Override
    protected void onCreate(Bundle estado) {
        super.onCreate(estado);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
        if (Build.VERSION.SDK_INT >= 28) {
            getWindow().getAttributes().layoutInDisplayCutoutMode =
                    WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES;
        }
        // o jogo anda a 60 quadros por segundo; em tela de 90 ou 120 Hz o ritmo ficaria irregular
        WindowManager.LayoutParams janela = getWindow().getAttributes();
        janela.preferredRefreshRate = 60f;
        getWindow().setAttributes(janela);
        tela = new WebView(this);
        tela.setBackgroundColor(Color.BLACK);
        tela.setOverScrollMode(View.OVER_SCROLL_NEVER);
        WebSettings s = tela.getSettings();
        s.setJavaScriptEnabled(true);
        s.setDomStorageEnabled(true);
        s.setMediaPlaybackRequiresUserGesture(false);
        s.setAllowFileAccess(false);
        s.setAllowContentAccess(false);
        s.setTextZoom(100);
        tela.setWebViewClient(new Arquivos());
        setContentView(tela);
        tela.requestFocus(); // teclado e controle funcionam antes do primeiro toque
        tela.loadUrl("https://" + ORIGEM + "/index.html");
    }

    private class Arquivos extends WebViewClient {
        @Override
        public WebResourceResponse shouldInterceptRequest(WebView v, WebResourceRequest r) {
            String nome = r.getUrl().getLastPathSegment();
            if (ORIGEM.equals(r.getUrl().getHost()) && nome != null) {
                try {
                    return new WebResourceResponse(tipo(nome), nome.endsWith(".html") ? "utf-8" : null,
                            getAssets().open(nome));
                } catch (IOException ausente) {
                    // cai no 404 abaixo
                }
            }
            return new WebResourceResponse("text/plain", "utf-8", 404, "Not Found", null,
                    new ByteArrayInputStream(new byte[0]));
        }

        @Override
        public boolean shouldOverrideUrlLoading(WebView v, WebResourceRequest r) {
            return true; // o jogo nao navega para lugar nenhum
        }
    }

    private static String tipo(String nome) {
        if (nome.endsWith(".html")) return "text/html";
        if (nome.endsWith(".js")) return "text/javascript";
        if (nome.endsWith(".wasm")) return "application/wasm";
        if (nome.endsWith(".woff2")) return "font/woff2";
        return "application/octet-stream";
    }

    @Override
    public void onWindowFocusChanged(boolean foco) {
        super.onWindowFocusChanged(foco);
        if (foco) telaCheia();
    }

    @SuppressWarnings("deprecation")
    private void telaCheia() {
        if (Build.VERSION.SDK_INT >= 30) {
            getWindow().setDecorFitsSystemWindows(false);
            WindowInsetsController c = getWindow().getInsetsController();
            if (c != null) {
                c.setSystemBarsBehavior(WindowInsetsController.BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE);
                c.hide(WindowInsets.Type.systemBars());
            }
        } else {
            getWindow().getDecorView().setSystemUiVisibility(View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY
                    | View.SYSTEM_UI_FLAG_FULLSCREEN | View.SYSTEM_UI_FLAG_HIDE_NAVIGATION
                    | View.SYSTEM_UI_FLAG_LAYOUT_STABLE | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
                    | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION);
        }
    }

    @Override
    protected void onPause() {
        tela.evaluateJavascript("limpa();audio(false)", null);
        tela.onPause();
        super.onPause();
    }

    @Override
    protected void onResume() {
        super.onResume();
        tela.onResume();
        tela.evaluateJavascript("window.Module&&audio(true)", null);
    }

    @Override
    protected void onDestroy() {
        tela.destroy();
        super.onDestroy();
    }

    /** Start do controle ou Esc do teclado: pausa ou continua, sem depender do foco da pagina. */
    @Override
    public boolean dispatchKeyEvent(KeyEvent e) {
        int k = e.getKeyCode();
        if (k != KeyEvent.KEYCODE_BUTTON_START && k != KeyEvent.KEYCODE_ESCAPE) return super.dispatchKeyEvent(e);
        if (e.getAction() == KeyEvent.ACTION_DOWN && e.getRepeatCount() == 0) {
            tela.evaluateJavascript("HD.pausa(!HD.pausado)", null);
        }
        return true;
    }

    @SuppressWarnings("deprecation")
    @Override
    public void onBackPressed() {
        long agora = System.currentTimeMillis();
        if (agora - ultimoVoltar < 2000) {
            finish();
        } else {
            ultimoVoltar = agora;
            Toast.makeText(this, "Toque em voltar de novo para sair", Toast.LENGTH_SHORT).show();
        }
    }
}

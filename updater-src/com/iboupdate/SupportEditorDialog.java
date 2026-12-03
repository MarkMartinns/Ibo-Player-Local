package com.iboupdate;

import android.app.Activity;
import android.app.Dialog;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.CheckBox;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import com.flextv.livestore.helper.PreferenceHelper;

/**
 * "Apoiar o Editor" dialog & gentle periodic support prompt — using the exact same
 * wallet addresses and respectful schedule from FluxTube (MarkMartinns/FluxTube).
 */
public class SupportEditorDialog {

    // Exact wallet keys from MarkMartinns/FluxTube (DonationMethods.kt)
    private static final String WALLET_USDT_NAME   = "USDT (Ethereum ERC-20)";
    private static final String WALLET_USDT_TICKER = "USDT \u2022 ERC-20";
    private static final String WALLET_USDT_ADDR   = "0x657d8ad06ef005e590d865deb250c132d6b41881";

    private static final String WALLET_BTC_NAME    = "Bitcoin (BTC)";
    private static final String WALLET_BTC_TICKER  = "BTC";
    private static final String WALLET_BTC_ADDR    = "14jUUczHn9KrGJNCuFCR6GaEXgsUniri46";

    private static final String PREFS_NAME         = "ibo_support_editor_prefs";
    private static final String KEY_FIRST_LAUNCH   = "first_launch_ms";
    private static final String KEY_LAST_SHOWN     = "last_shown_ms";
    private static final String KEY_NEVER_SHOW     = "never_show";

    // Exact FluxTube schedule: 3 days grace period, at most once every 75 days
    private static final long GRACE_MS             = 3L * 24L * 60L * 60L * 1000L;
    private static final long INTERVAL_MS          = 75L * 24L * 60L * 60L * 1000L;

    private static volatile boolean sPromptEvaluatedThisSession = false;

    public static String getMenuTitle(Context context) {
        return isEnglish(context) ? "Support Editor" : "Apoiar o Editor";
    }

    /**
     * Evaluates the respectful FluxTube donation schedule once per app session on Home.
     */
    public static void maybeShowPeriodicPrompt(final Activity activity) {
        if (activity == null || activity.isFinishing() || sPromptEvaluatedThisSession) {
            return;
        }
        sPromptEvaluatedThisSession = true;
        try {
            final SharedPreferences prefs = activity.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE);
            if (prefs.getBoolean(KEY_NEVER_SHOW, false)) {
                return;
            }
            final long now = System.currentTimeMillis();
            long firstLaunch = prefs.getLong(KEY_FIRST_LAUNCH, 0L);
            if (firstLaunch == 0L) {
                prefs.edit().putLong(KEY_FIRST_LAUNCH, now).apply();
                return;
            }
            if (now - firstLaunch < GRACE_MS) {
                return;
            }
            long lastShown = prefs.getLong(KEY_LAST_SHOWN, 0L);
            if (lastShown != 0L && (now - lastShown) < INTERVAL_MS) {
                return;
            }
            new Handler(Looper.getMainLooper()).postDelayed(new Runnable() {
                @Override
                public void run() {
                    if (!activity.isFinishing()) {
                        showGentlePrompt(activity, prefs);
                    }
                }
            }, 2200L);
        } catch (Throwable ignored) {
        }
    }

    private static void showGentlePrompt(final Activity activity, final SharedPreferences prefs) {
        try {
            final boolean en = isEnglish(activity);
            final GlobalThemeManager.ThemeSpec spec = GlobalThemeManager.getCurrentSpec(activity);
            final float d = getDensity(activity);

            final Dialog dialog = new Dialog(activity);
            dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);
            dialog.setCancelable(true);
            dialog.setCanceledOnTouchOutside(true);

            LinearLayout root = new LinearLayout(activity);
            root.setOrientation(LinearLayout.VERTICAL);
            root.setGravity(Gravity.CENTER_HORIZONTAL);
            int pad = dp(d, 18);
            root.setPadding(pad, pad, pad, pad);
            root.setBackground(GlobalThemeManager.roundRect(
                    (spec.bgMid & 0x00FFFFFF) | 0xF7000000,
                    dp(d, 16), dp(d, 1.5f), spec.border));

            // Heart badge
            TextView heart = new TextView(activity);
            heart.setText("\u2764");
            heart.setTextColor(Color.WHITE);
            heart.setTextSize(TypedValue.COMPLEX_UNIT_SP, 22f);
            heart.setGravity(Gravity.CENTER);
            LinearLayout.LayoutParams hLp = new LinearLayout.LayoutParams(dp(d, 50), dp(d, 50));
            ((ViewGroup.MarginLayoutParams) hLp).bottomMargin = dp(d, 10);
            heart.setLayoutParams(hLp);
            heart.setBackground(GlobalThemeManager.roundRect(spec.accent, dp(d, 25), 0, 0));
            root.addView(heart);

            TextView tvTitle = new TextView(activity);
            tvTitle.setText(en ? "Enjoying IBO Player Pro?" : "Est\u00e1 curtindo o IBO Player Pro?");
            tvTitle.setTextColor(Color.WHITE);
            tvTitle.setTypeface(Typeface.DEFAULT_BOLD, Typeface.BOLD);
            tvTitle.setTextSize(TypedValue.COMPLEX_UNIT_SP, 16f);
            tvTitle.setGravity(Gravity.CENTER);
            root.addView(tvTitle);

            TextView tvMsg = new TextView(activity);
            tvMsg.setText(en
                    ? "IBO Player Pro Local is free and ad-free. If it earned a spot on your device, a small support helps keep updates coming."
                    : "O IBO Player Pro Local \u00e9 gratuito e sem an\u00fancios. Se ele conquistou um lugar no seu aparelho, um pequeno apoio ajuda a manter as atualiza\u00e7\u00f5es.");
            tvMsg.setTextColor(0xFFCBD5E1);
            tvMsg.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12f);
            tvMsg.setGravity(Gravity.CENTER);
            LinearLayout.LayoutParams mLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            ((ViewGroup.MarginLayoutParams) mLp).topMargin = dp(d, 8);
            tvMsg.setLayoutParams(mLp);
            root.addView(tvMsg);

            TextView tvMethods = new TextView(activity);
            tvMethods.setText("USDT (ERC-20) \u00b7 Bitcoin (BTC)");
            tvMethods.setTextColor(spec.accentBright);
            tvMethods.setTypeface(Typeface.DEFAULT_BOLD, Typeface.BOLD);
            tvMethods.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11f);
            tvMethods.setGravity(Gravity.CENTER);
            LinearLayout.LayoutParams metLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            ((ViewGroup.MarginLayoutParams) metLp).topMargin = dp(d, 8);
            tvMethods.setLayoutParams(metLp);
            root.addView(tvMethods);

            final CheckBox cbNever = new CheckBox(activity);
            cbNever.setText(en ? "Don't show again" : "N\u00e3o mostrar novamente");
            cbNever.setTextColor(0xFF94A3B8);
            cbNever.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11.5f);
            cbNever.setFocusable(true);
            LinearLayout.LayoutParams cbLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            ((ViewGroup.MarginLayoutParams) cbLp).topMargin = dp(d, 10);
            cbNever.setLayoutParams(cbLp);
            root.addView(cbNever);

            LinearLayout btnRow = new LinearLayout(activity);
            btnRow.setOrientation(LinearLayout.HORIZONTAL);
            btnRow.setGravity(Gravity.CENTER);
            LinearLayout.LayoutParams brLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            ((ViewGroup.MarginLayoutParams) brLp).topMargin = dp(d, 14);
            btnRow.setLayoutParams(brLp);

            TextView btnLater = makeDialogBtn(activity, en ? "Maybe later" : "Talvez mais tarde", false, spec, d);
            LinearLayout.LayoutParams lLp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f);
            ((ViewGroup.MarginLayoutParams) lLp).rightMargin = dp(d, 8);
            btnLater.setLayoutParams(lLp);
            btnLater.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    recordDismiss(prefs, cbNever.isChecked());
                    dialog.dismiss();
                }
            });
            btnRow.addView(btnLater);

            TextView btnSupport = makeDialogBtn(activity, en ? "Support Editor" : "Apoiar o Editor", true, spec, d);
            btnSupport.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f));
            btnSupport.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    recordDismiss(prefs, cbNever.isChecked());
                    dialog.dismiss();
                    show(activity);
                }
            });
            btnRow.addView(btnSupport);
            root.addView(btnRow);

            dialog.setContentView(root);
            Window win = dialog.getWindow();
            if (win != null) {
                DisplayMetrics dm = activity.getResources().getDisplayMetrics();
                int sw = (dm != null && dm.widthPixels > 0) ? dm.widthPixels : dp(d, 560);
                int w = Math.min(dp(d, 440), Math.round(sw * 0.90f));
                win.setLayout(w, ViewGroup.LayoutParams.WRAP_CONTENT);
                win.setBackgroundDrawable(new ColorDrawable(0x00000000));
                win.setDimAmount(0.76f);
            }
            dialog.show();
            btnSupport.requestFocus();
        } catch (Throwable ignored) {
        }
    }

    private static void recordDismiss(SharedPreferences prefs, boolean neverAgain) {
        try {
            SharedPreferences.Editor ed = prefs.edit();
            ed.putLong(KEY_LAST_SHOWN, System.currentTimeMillis());
            if (neverAgain) {
                ed.putBoolean(KEY_NEVER_SHOW, true);
            }
            ed.apply();
        } catch (Throwable ignored) {
        }
    }

    /**
     * Full "Apoiar o Editor" dialog opened from Configurações -> Apoiar o Editor
     * or from the periodic support prompt.
     */
    public static void show(final Activity activity) {
        if (activity == null || activity.isFinishing()) {
            return;
        }
        try {
            final boolean en = isEnglish(activity);
            final GlobalThemeManager.ThemeSpec spec = GlobalThemeManager.getCurrentSpec(activity);
            final float d = getDensity(activity);

            final Dialog dialog = new Dialog(activity);
            dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);
            dialog.setCancelable(true);
            dialog.setCanceledOnTouchOutside(true);

            LinearLayout root = new LinearLayout(activity);
            root.setOrientation(LinearLayout.VERTICAL);
            int pad = dp(d, 16);
            root.setPadding(pad, dp(d, 14), pad, dp(d, 14));
            root.setBackground(GlobalThemeManager.roundRect(
                    (spec.bgMid & 0x00FFFFFF) | 0xF7000000,
                    dp(d, 16), dp(d, 1.5f), spec.border));

            // Header bar
            LinearLayout header = new LinearLayout(activity);
            header.setOrientation(LinearLayout.HORIZONTAL);
            header.setGravity(Gravity.CENTER_VERTICAL);
            LinearLayout.LayoutParams headerLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            ((ViewGroup.MarginLayoutParams) headerLp).bottomMargin = dp(d, 10);
            header.setLayoutParams(headerLp);

            TextView heartBadge = new TextView(activity);
            heartBadge.setText("\u2764");
            heartBadge.setTextColor(Color.WHITE);
            heartBadge.setTextSize(TypedValue.COMPLEX_UNIT_SP, 16f);
            heartBadge.setGravity(Gravity.CENTER);
            LinearLayout.LayoutParams hbLp = new LinearLayout.LayoutParams(dp(d, 34), dp(d, 34));
            ((ViewGroup.MarginLayoutParams) hbLp).rightMargin = dp(d, 10);
            heartBadge.setLayoutParams(hbLp);
            heartBadge.setBackground(GlobalThemeManager.roundRect(spec.accent, dp(d, 17), 0, 0));
            header.addView(heartBadge);

            LinearLayout titleCol = new LinearLayout(activity);
            titleCol.setOrientation(LinearLayout.VERTICAL);
            titleCol.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f));

            TextView tvTitle = new TextView(activity);
            tvTitle.setText(en ? "Support & Donations" : "Apoiar o Editor");
            tvTitle.setTextColor(Color.WHITE);
            tvTitle.setTypeface(Typeface.DEFAULT_BOLD, Typeface.BOLD);
            tvTitle.setTextSize(TypedValue.COMPLEX_UNIT_SP, 16f);
            tvTitle.setSingleLine(true);
            titleCol.addView(tvTitle);

            TextView tvSub = new TextView(activity);
            tvSub.setText(en ? "IBO Player Pro Local \u2022 Mark (@MarkMartinns)" : "IBO Player Pro Local \u2022 Mark (@MarkMartinns)");
            tvSub.setTextColor(spec.accentBright);
            tvSub.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10.5f);
            tvSub.setSingleLine(true);
            titleCol.addView(tvSub);
            header.addView(titleCol);

            TextView btnClose = makeDialogBtn(activity, "\u2715 " + (en ? "Close" : "Fechar"), false, spec, d);
            btnClose.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    dialog.dismiss();
                }
            });
            header.addView(btnClose);
            root.addView(header);

            // Scrollable body (safe on small phones & landscape TV)
            ScrollView scroll = new ScrollView(activity);
            scroll.setFillViewport(true);
            scroll.setLayoutParams(new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            LinearLayout body = new LinearLayout(activity);
            body.setOrientation(LinearLayout.VERTICAL);

            TextView tvDesc = new TextView(activity);
            tvDesc.setText(en
                    ? "If this app is useful to you, you can support IBO Player Pro Local development via USDT (ERC-20) or Bitcoin (BTC) below. Tap or press OK on any wallet to copy the address."
                    : "Se este aplicativo \u00e9 \u00fatil para voc\u00ea, pode apoiar o desenvolvimento do IBO Player Pro Local via USDT (ERC-20) ou Bitcoin (BTC) abaixo. Toque ou pressione OK para copiar a chave.");
            tvDesc.setTextColor(0xFFCBD5E1);
            tvDesc.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11.5f);
            LinearLayout.LayoutParams dLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            ((ViewGroup.MarginLayoutParams) dLp).bottomMargin = dp(d, 10);
            tvDesc.setLayoutParams(dLp);
            body.addView(tvDesc);

            TextView tvSec = new TextView(activity);
            tvSec.setText(en ? "CRYPTOCURRENCY WALLETS" : "CHAVES DE APOIO (MESMAS DO FLUXTUBE)");
            tvSec.setTextColor(spec.accentBright);
            tvSec.setTypeface(Typeface.DEFAULT_BOLD, Typeface.BOLD);
            tvSec.setTextSize(TypedValue.COMPLEX_UNIT_SP, 9.5f);
            LinearLayout.LayoutParams sLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            ((ViewGroup.MarginLayoutParams) sLp).bottomMargin = dp(d, 6);
            tvSec.setLayoutParams(sLp);
            body.addView(tvSec);

            LinearLayout usdtCard = buildWalletCard(
                    activity, WALLET_USDT_NAME, WALLET_USDT_TICKER, WALLET_USDT_ADDR, en, spec, d);
            LinearLayout.LayoutParams uLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            ((ViewGroup.MarginLayoutParams) uLp).bottomMargin = dp(d, 8);
            usdtCard.setLayoutParams(uLp);
            body.addView(usdtCard);

            LinearLayout btcCard = buildWalletCard(
                    activity, WALLET_BTC_NAME, WALLET_BTC_TICKER, WALLET_BTC_ADDR, en, spec, d);
            LinearLayout.LayoutParams bLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            ((ViewGroup.MarginLayoutParams) bLp).bottomMargin = dp(d, 10);
            btcCard.setLayoutParams(bLp);
            body.addView(btcCard);

            TextView tvThanks = new TextView(activity);
            tvThanks.setText(en ? "Thank you for your support! \u2764\ufe0f" : "Obrigado pelo seu apoio! \u2764\ufe0f");
            tvThanks.setTextColor(0xFF94A3B8);
            tvThanks.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11f);
            tvThanks.setGravity(Gravity.CENTER);
            body.addView(tvThanks);

            scroll.addView(body);
            root.addView(scroll);

            dialog.setContentView(root);
            Window win = dialog.getWindow();
            if (win != null) {
                DisplayMetrics dm = activity.getResources().getDisplayMetrics();
                int sw = (dm != null && dm.widthPixels > 0) ? dm.widthPixels : dp(d, 640);
                int sh = (dm != null && dm.heightPixels > 0) ? dm.heightPixels : dp(d, 400);
                int w = Math.min(dp(d, 520), Math.round(sw * 0.92f));
                int h = Math.min(ViewGroup.LayoutParams.WRAP_CONTENT, Math.round(sh * 0.90f));
                win.setLayout(w, ViewGroup.LayoutParams.WRAP_CONTENT);
                win.setBackgroundDrawable(new ColorDrawable(0x00000000));
                win.setDimAmount(0.78f);
            }
            dialog.show();
            usdtCard.requestFocus();
        } catch (Throwable t) {
            t.printStackTrace();
        }
    }

    private static LinearLayout buildWalletCard(
            final Activity activity, final String name, final String ticker, final String address,
            final boolean en, final GlobalThemeManager.ThemeSpec spec, final float d) {
        final LinearLayout card = new LinearLayout(activity);
        card.setOrientation(LinearLayout.HORIZONTAL);
        card.setGravity(Gravity.CENTER_VERTICAL);
        card.setFocusable(true);
        card.setClickable(true);
        card.setPadding(dp(d, 12), dp(d, 10), dp(d, 12), dp(d, 10));
        card.setBackground(GlobalThemeManager.roundRect(spec.surface, dp(d, 12), dp(d, 1f), spec.border));

        LinearLayout leftCol = new LinearLayout(activity);
        leftCol.setOrientation(LinearLayout.VERTICAL);
        leftCol.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f));

        TextView tvTicker = new TextView(activity);
        tvTicker.setText(ticker);
        tvTicker.setTextColor(spec.accentBright);
        tvTicker.setTypeface(Typeface.DEFAULT_BOLD, Typeface.BOLD);
        tvTicker.setTextSize(TypedValue.COMPLEX_UNIT_SP, 9.5f);
        leftCol.addView(tvTicker);

        TextView tvName = new TextView(activity);
        tvName.setText(name);
        tvName.setTextColor(Color.WHITE);
        tvName.setTypeface(Typeface.DEFAULT_BOLD, Typeface.BOLD);
        tvName.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13f);
        leftCol.addView(tvName);

        TextView tvAddr = new TextView(activity);
        tvAddr.setText(address);
        tvAddr.setTextColor(0xFFE2E8F0);
        tvAddr.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10.5f);
        tvAddr.setSingleLine(true);
        tvAddr.setEllipsize(TextUtils.TruncateAt.MIDDLE);
        LinearLayout.LayoutParams aLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        ((ViewGroup.MarginLayoutParams) aLp).topMargin = dp(d, 3);
        tvAddr.setLayoutParams(aLp);
        leftCol.addView(tvAddr);
        card.addView(leftCol);

        final TextView tvCopy = new TextView(activity);
        tvCopy.setText(en ? "Copy" : "Copiar");
        tvCopy.setTextColor(Color.WHITE);
        tvCopy.setTypeface(Typeface.DEFAULT_BOLD, Typeface.BOLD);
        tvCopy.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10.5f);
        tvCopy.setPadding(dp(d, 10), dp(d, 6), dp(d, 10), dp(d, 6));
        tvCopy.setBackground(GlobalThemeManager.roundRect(spec.accent, dp(d, 8), 0, 0));
        LinearLayout.LayoutParams cLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        ((ViewGroup.MarginLayoutParams) cLp).leftMargin = dp(d, 10);
        tvCopy.setLayoutParams(cLp);
        card.addView(tvCopy);

        card.setOnFocusChangeListener(new View.OnFocusChangeListener() {
            @Override
            public void onFocusChange(View v, boolean hasFocus) {
                v.setBackground(GlobalThemeManager.roundRect(
                        hasFocus ? spec.cardFocus : spec.surface,
                        dp(d, 12),
                        dp(d, hasFocus ? 2.5f : 1f),
                        hasFocus ? spec.accentBright : spec.border));
                v.setScaleX(hasFocus ? 1.02f : 1.0f);
                v.setScaleY(hasFocus ? 1.02f : 1.0f);
                if (Build.VERSION.SDK_INT >= 21) {
                    v.setElevation(dp(d, hasFocus ? 8 : 1));
                }
            }
        });

        card.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                copyAddress(activity, name, address, en);
                tvCopy.setText(en ? "\u2713 Copied" : "\u2713 Copiado");
                tvCopy.setBackground(GlobalThemeManager.roundRect(0xFF10B981, dp(d, 8), 0, 0));
                new Handler(Looper.getMainLooper()).postDelayed(new Runnable() {
                    @Override
                    public void run() {
                        try {
                            tvCopy.setText(en ? "Copy" : "Copiar");
                            tvCopy.setBackground(GlobalThemeManager.roundRect(spec.accent, dp(d, 8), 0, 0));
                        } catch (Throwable ignored) {
                        }
                    }
                }, 2200L);
            }
        });

        return card;
    }

    private static void copyAddress(Activity activity, String label, String address, boolean en) {
        try {
            Object svc = activity.getSystemService(Context.CLIPBOARD_SERVICE);
            if (svc instanceof ClipboardManager) {
                ClipData clip = ClipData.newPlainText(label, address);
                ((ClipboardManager) svc).setPrimaryClip(clip);
            }
            Toast.makeText(
                    activity,
                    en ? "Address copied to clipboard!" : "Endere\u00e7o copiado para a \u00e1rea de transfer\u00eancia!",
                    Toast.LENGTH_SHORT).show();
        } catch (Throwable ignored) {
        }
    }

    private static TextView makeDialogBtn(
            Activity activity, String label, final boolean primary,
            final GlobalThemeManager.ThemeSpec spec, final float d) {
        TextView btn = new TextView(activity);
        btn.setText(label);
        btn.setTextColor(Color.WHITE);
        btn.setTypeface(Typeface.DEFAULT_BOLD, Typeface.BOLD);
        btn.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11.5f);
        btn.setGravity(Gravity.CENTER);
        btn.setPadding(dp(d, 12), dp(d, 8), dp(d, 12), dp(d, 8));
        btn.setFocusable(true);
        btn.setClickable(true);
        btn.setBackground(GlobalThemeManager.roundRect(
                primary ? spec.accent : spec.surface,
                dp(d, 9), dp(d, 1f), primary ? Color.WHITE : spec.border));
        btn.setOnFocusChangeListener(new View.OnFocusChangeListener() {
            @Override
            public void onFocusChange(View v, boolean hasFocus) {
                v.setBackground(GlobalThemeManager.roundRect(
                        hasFocus ? spec.surfaceFocus : (primary ? spec.accent : spec.surface),
                        dp(d, 9), dp(d, hasFocus ? 2f : 1f),
                        hasFocus ? Color.WHITE : (primary ? Color.WHITE : spec.border)));
            }
        });
        return btn;
    }

    private static boolean isEnglish(Context ctx) {
        try {
            String lang = new PreferenceHelper(ctx).getSharedPreferenceLanguageCode();
            return "en".equalsIgnoreCase(lang);
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static float getDensity(Context ctx) {
        try {
            DisplayMetrics dm = ctx.getResources().getDisplayMetrics();
            if (dm != null && dm.density > 0f) return dm.density;
        } catch (Throwable ignored) {
        }
        return 2.0f;
    }

    private static int dp(float density, float dpVal) {
        return Math.max(1, Math.round(dpVal * density));
    }
}

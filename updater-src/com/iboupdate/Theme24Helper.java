package com.iboupdate;

import android.app.Activity;
import android.content.Intent;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.util.DisplayMetrics;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import com.flextv.livestore.activities.SearchActivity;
import com.flextv.livestore.helper.PreferenceHelper;
import java.util.Calendar;

public class Theme24Helper {

    private static final int ID_LY_LIVE    = 0x7f0b0245;
    private static final int ID_LY_MOVIE   = 0x7f0b0249;
    private static final int ID_LY_SERIES  = 0x7f0b0250;
    private static final int ID_LY_ACCOUNT = 0x7f0b022f;
    private static final int ID_LY_CHANGE  = 0x7f0b0239;
    private static final int ID_LY_SETTING = 0x7f0b0251;
    private static final int ID_LY_RELOAD  = 0x7f0b024c;
    private static final int ID_LY_EXIT    = 0x7f0b0240;
    private static final int ID_LY_SEARCH  = 0x7f0b024e;
    private static final int ID_TXT_ACCOUNT = 0x7f0b03b6;

    private static final String[] MONTHS_PT = {
        "JAN", "FEV", "MAR", "ABR", "MAI", "JUN",
        "JUL", "AGO", "SET", "OUT", "NOV", "DEZ"
    };
    private static final String[] MONTHS_EN = {
        "JAN", "FEB", "MAR", "APR", "MAY", "JUN",
        "JUL", "AUG", "SEP", "OCT", "NOV", "DEC"
    };

    public static boolean setupIfTheme24(final Activity activity) {
        if (activity == null) {
            return false;
        }
        try {
            View content = activity.findViewById(0x01020002);
            if (!(content instanceof ViewGroup) || ((ViewGroup) content).getChildCount() == 0) {
                return false;
            }
            View root = ((ViewGroup) content).getChildAt(0);
            Object tag = (root != null) ? root.getTag() : null;
            if (!"t24_root".equals(tag) && !"custom_home_root".equals(tag)) {
                return false;
            }

            float density = 2.0f;
            try {
                DisplayMetrics dm = activity.getResources().getDisplayMetrics();
                if (dm != null && dm.density > 0f) {
                    density = dm.density;
                }
            } catch (Throwable ignored) {
            }

            // Garante o rótulo "Temas" / "Themes" no 4º cartão (em vez de "Conta")
            String lang = "";
            try {
                lang = new PreferenceHelper(activity).getSharedPreferenceLanguageCode();
            } catch (Throwable ignored) {
            }
            final boolean isEn = "en".equalsIgnoreCase(lang);

            View tvAcc = root.findViewById(ID_TXT_ACCOUNT);
            if (tvAcc instanceof TextView) {
                ((TextView) tvAcc).setText(isEn ? "Themes" : "Temas");
            }

            // Configura o botão de Busca (lupa) no rodapé direito
            View btnSearch = root.findViewById(ID_LY_SEARCH);
            if (btnSearch == null) {
                btnSearch = root.findViewWithTag("t24_btn_search");
            }
            if (btnSearch != null) {
                btnSearch.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        try {
                            Intent intent = new Intent(activity, SearchActivity.class);
                            intent.putExtra("is_live", false);
                            intent.putExtra("search_key", "");
                            activity.startActivity(intent);
                        } catch (Throwable ignored) {
                        }
                    }
                });
            }

            // Efeito suave de foco + elevação nos 4 cartões neon e botões do rodapé
            int[] bigCards = { ID_LY_LIVE, ID_LY_MOVIE, ID_LY_SERIES, ID_LY_ACCOUNT };
            for (int i = 0; i < bigCards.length; i++) {
                View card = root.findViewById(bigCards[i]);
                attachFocusZoom(card, 1.055f, density * 14f, density * 3f);
            }

            int[] smallBtns = { ID_LY_RELOAD, ID_LY_EXIT, ID_LY_SEARCH, ID_LY_CHANGE, ID_LY_SETTING };
            for (int i = 0; i < smallBtns.length; i++) {
                View btn = root.findViewById(smallBtns[i]);
                attachFocusZoom(btn, 1.06f, density * 8f, density * 1f);
            }

            // Relógio e data ao vivo no topo direito (ex.: "DEZ 03  19:45")
            View dateV = root.findViewWithTag("t24_date");
            View clockV = root.findViewWithTag("t24_clock");
            if (dateV instanceof TextView && clockV instanceof TextView) {
                final TextView tvDate = (TextView) dateV;
                final TextView tvClock = (TextView) clockV;
                final Handler handler = new Handler(Looper.getMainLooper());
                final Runnable ticker = new Runnable() {
                    @Override
                    public void run() {
                        if (activity.isFinishing() || activity.isDestroyed()) {
                            return;
                        }
                        try {
                            Calendar cal = Calendar.getInstance();
                            int month = cal.get(Calendar.MONTH);
                            int day = cal.get(Calendar.DAY_OF_MONTH);
                            int hour = cal.get(Calendar.HOUR_OF_DAY);
                            int min = cal.get(Calendar.MINUTE);
                            String mName = (month >= 0 && month < 12)
                                    ? (isEn ? MONTHS_EN[month] : MONTHS_PT[month])
                                    : "";
                            tvDate.setText(mName + " " + (day < 10 ? "0" : "") + day);
                            tvClock.setText((hour < 10 ? "0" : "") + hour + ":" + (min < 10 ? "0" : "") + min);
                        } catch (Throwable ignored) {
                        }
                        handler.postDelayed(this, 15000L);
                    }
                };
                ticker.run();
            }

            return true;
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static void attachFocusZoom(View v, final float focusedScale, final float focusedElev, final float normalElev) {
        if (v == null) return;
        final boolean initiallyFocused = v.isFocused();
        v.setScaleX(initiallyFocused ? focusedScale : 1.0f);
        v.setScaleY(initiallyFocused ? focusedScale : 1.0f);
        if (Build.VERSION.SDK_INT >= 21) {
            v.setElevation(initiallyFocused ? focusedElev : normalElev);
        }
        v.setOnFocusChangeListener(new View.OnFocusChangeListener() {
            @Override
            public void onFocusChange(View view, boolean hasFocus) {
                view.setScaleX(hasFocus ? focusedScale : 1.0f);
                view.setScaleY(hasFocus ? focusedScale : 1.0f);
                if (Build.VERSION.SDK_INT >= 21) {
                    view.setElevation(hasFocus ? focusedElev : normalElev);
                }
                if (hasFocus) {
                    view.bringToFront();
                }
            }
        });
    }
}

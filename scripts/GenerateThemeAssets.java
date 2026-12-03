import java.awt.*;
import java.awt.geom.*;
import java.awt.image.BufferedImage;
import java.io.File;
import java.util.Iterator;
import javax.imageio.IIOImage;
import javax.imageio.ImageIO;
import javax.imageio.ImageWriteParam;
import javax.imageio.ImageWriter;
import javax.imageio.stream.ImageOutputStream;

public class GenerateThemeAssets {

    private static final String ROOT = "C:\\Users\\Mark\\.gemini\\antigravity\\scratch\\ibo-26-temas";
    private static final File DRAWABLE_DIR = new File(ROOT, "apk\\res\\drawable");
    private static final File NODPI_DIR = new File(ROOT, "apk\\res\\drawable-nodpi");
    private static final File PREVIEW_DIR = new File(ROOT, "apk\\assets\\theme_previews");
    private static final File CONTACT_SHEET = new File(
            "C:\\Users\\Mark\\.gemini\\antigravity\\brain\\89e78021-abfd-409f-ac61-8a40d2edf94f\\scratch\\themes_contact_sheet_v49.jpg");

    public static void main(String[] args) throws Exception {
        NODPI_DIR.mkdirs();
        PREVIEW_DIR.mkdirs();
        CONTACT_SHEET.getParentFile().mkdirs();

        // 1. Generate Theme 24 Background (1280x720) & 4 Neon Cards
        BufferedImage t24Bg = renderTheme24Background(1280, 720);
        saveJpg(t24Bg, new File(NODPI_DIR, "t24_bg.jpg"), 0.92f);

        BufferedImage c1N = renderNeonCard(440, 440,
                new Color(0x9E, 0x16, 0x42), new Color(0x52, 0x26, 0x8C), new Color(0x00, 0xD2, 0xC6),
                new Color(0xE8, 0x1C, 0x52), false, new Color(0xFF, 0x4D, 0x7A));
        BufferedImage c1F = renderNeonCard(440, 440,
                new Color(0xB8, 0x18, 0x4A), new Color(0x5E, 0x2A, 0x9C), new Color(0x00, 0xE6, 0xD8),
                new Color(0xFF, 0x2A, 0x64), true, new Color(0xFF, 0x52, 0x82));
        savePng(c1N, new File(NODPI_DIR, "t24_card_live_normal.png"));
        savePng(c1F, new File(NODPI_DIR, "t24_card_live_focus.png"));

        BufferedImage c2N = renderNeonCard(440, 440,
                new Color(0xF2, 0x6A, 0x24), new Color(0xE8, 0x20, 0x76), new Color(0xF0, 0x28, 0x8E),
                new Color(0x28, 0x42, 0xB8), false, new Color(0xFF, 0x62, 0x7E));
        BufferedImage c2F = renderNeonCard(440, 440,
                new Color(0xFF, 0x7A, 0x30), new Color(0xFA, 0x28, 0x84), new Color(0xFF, 0x3A, 0x9E),
                new Color(0x36, 0x52, 0xD2), true, new Color(0xFF, 0x72, 0x8C));
        savePng(c2N, new File(NODPI_DIR, "t24_card_movie_normal.png"));
        savePng(c2F, new File(NODPI_DIR, "t24_card_movie_focus.png"));

        BufferedImage c3N = renderNeonCard(440, 440,
                new Color(0xA4, 0x26, 0xEE), new Color(0x5E, 0x24, 0xB8), new Color(0x36, 0xB4, 0xFA),
                new Color(0x7C, 0x2E, 0xF0), false, new Color(0xB4, 0x5C, 0xFF));
        BufferedImage c3F = renderNeonCard(440, 440,
                new Color(0xB8, 0x32, 0xFF), new Color(0x6C, 0x2E, 0xCC), new Color(0x48, 0xC6, 0xFF),
                new Color(0x8C, 0x3E, 0xFF), true, new Color(0xC2, 0x72, 0xFF));
        savePng(c3N, new File(NODPI_DIR, "t24_card_series_normal.png"));
        savePng(c3F, new File(NODPI_DIR, "t24_card_series_focus.png"));

        BufferedImage c4N = renderNeonCard(440, 440,
                new Color(0xEA, 0x46, 0x72), new Color(0x28, 0x7A, 0xB8), new Color(0x00, 0xD2, 0xDA),
                new Color(0x16, 0x32, 0x6E), false, new Color(0x38, 0xE2, 0xEB));
        BufferedImage c4F = renderNeonCard(440, 440,
                new Color(0xFF, 0x56, 0x84), new Color(0x32, 0x8E, 0xCC), new Color(0x14, 0xE8, 0xEE),
                new Color(0x1E, 0x42, 0x86), true, new Color(0x58, 0xF0, 0xF8));
        savePng(c4N, new File(NODPI_DIR, "t24_card_themes_normal.png"));
        savePng(c4F, new File(NODPI_DIR, "t24_card_themes_focus.png"));

        // 2. Generate 8 Brand-New Custom Theme Backgrounds (1280x720) in drawable-nodpi
        BufferedImage bg8  = renderBgEmeraldMatrix(1280, 720);
        BufferedImage bg9  = renderBgCinemaCrimson(1280, 720);
        BufferedImage bg11 = renderBgGoldImperial(1280, 720);
        BufferedImage bg18 = renderBgAuroraCyber(1280, 720);
        BufferedImage bg20 = renderBgOceanGlass(1280, 720);
        BufferedImage bg21 = renderBgSunsetAmoled(1280, 720);
        BufferedImage bg25 = renderBgAppleMinimal(1280, 720);
        BufferedImage bg26 = renderBgSynthwavePurple(1280, 720);

        saveJpg(bg8,  new File(NODPI_DIR, "ct_bg_8.jpg"),  0.88f);
        saveJpg(bg9,  new File(NODPI_DIR, "ct_bg_9.jpg"),  0.88f);
        saveJpg(bg11, new File(NODPI_DIR, "ct_bg_11.jpg"), 0.88f);
        saveJpg(bg18, new File(NODPI_DIR, "ct_bg_18.jpg"), 0.88f);
        saveJpg(bg20, new File(NODPI_DIR, "ct_bg_20.jpg"), 0.88f);
        saveJpg(bg21, new File(NODPI_DIR, "ct_bg_21.jpg"), 0.88f);
        saveJpg(bg25, new File(NODPI_DIR, "ct_bg_25.jpg"), 0.88f);
        saveJpg(bg26, new File(NODPI_DIR, "ct_bg_26.jpg"), 0.88f);
        System.out.println("Generated 8 custom theme backgrounds (ct_bg_*.jpg) in drawable-nodpi.");

        // 3. Load real APK images to compose authentic 16:9 previews for ALL 26 themes
        BufferedImage bg1 = loadDrawable("background1.jpg");
        BufferedImage logo = loadDrawable("home_logo.png");
        BufferedImage canaisV = loadDrawable("canaisv.png");
        BufferedImage filmesV = loadDrawable("filmesv.png");
        BufferedImage seriesV = loadDrawable("seriesv.png");
        BufferedImage canaisVVV = loadDrawable("canaisvvv.png");
        BufferedImage filmesVVV = loadDrawable("filmesvvv.png");
        BufferedImage seriesVVV = loadDrawable("seriesvvv.png");
        BufferedImage canaisVVVV = loadDrawable("canaisvvvv.png");
        BufferedImage filmesVVVV = loadDrawable("filmesvvvv.png");
        BufferedImage seriesVVVV = loadDrawable("seriesvvvv.png");
        BufferedImage canaisV3 = loadDrawable("canaisvtres.png");
        BufferedImage filmesV3 = loadDrawable("filmesvtres.png");
        BufferedImage seriesV3 = loadDrawable("seriesvtres.png");
        BufferedImage catTv = loadDrawable("cat_tv.png");
        BufferedImage catVod = loadDrawable("cat_vod.png");
        BufferedImage catSer = loadDrawable("cat_series.png");
        BufferedImage catEpg = loadDrawable("cat_epg.png");
        BufferedImage icTv = loadDrawable("tv_icon.png");
        BufferedImage icMovie = loadDrawable("movie_icon.png");
        BufferedImage icSeries = loadDrawable("icon_series.png");

        BufferedImage[] previews = new BufferedImage[26];
        for (int t = 1; t <= 26; t++) {
            BufferedImage img;
            switch (t) {
                case 8:  img = renderPreviewT8Emerald(400, 225, bg8); break;
                case 9:  img = renderPreviewT9Crimson(400, 225, bg9); break;
                case 11: img = renderPreviewT11Gold(400, 225, bg11); break;
                case 18: img = renderPreviewT18Aurora(400, 225, bg18); break;
                case 20: img = renderPreviewT20Ocean(400, 225, bg20); break;
                case 21: img = renderPreviewT21Amoled(400, 225, bg21); break;
                case 24: img = renderTheme24Preview(400, 225, t24Bg, c1F, c2N, c3N, c4N); break;
                case 25: img = renderPreviewT25Minimal(400, 225, bg25); break;
                case 26: img = renderPreviewT26Synthwave(400, 225, bg26); break;
                default:
                    img = renderLegacyThemePreview(t, 400, 225, bg1, logo,
                            canaisV, filmesV, seriesV,
                            canaisVVV, filmesVVV, seriesVVV,
                            canaisVVVV, filmesVVVV, seriesVVVV,
                            canaisV3, filmesV3, seriesV3,
                            catTv, catVod, catSer, catEpg,
                            icTv, icMovie, icSeries);
                    break;
            }
            previews[t - 1] = img;
            saveJpg(img, new File(PREVIEW_DIR, "theme_" + t + ".jpg"), 0.87f);
        }
        System.out.println("Generated all 26 theme preview thumbnails in assets/theme_previews/.");

        // 4. Render verification contact sheet (5 cols x 6 rows)
        String[] labels = {
            "T1 Cl\u00e1ssico", "T2 Cart\u00f5es", "T3 Lateral", "T4 Vidro", "T5 4 Colunas",
            "T6 P\u00f4ster", "T7 Pilares", "T8 Esmeralda*", "T9 Crimson*", "T10 Barra Inf.",
            "T11 Ouro Imp.*", "T12 Barra Sup.", "T13 Largos", "T14 Faixas", "T15 Assim\u00e9trico",
            "T16 Banners", "T17 Gaveta", "T18 Aurora*", "T19 4 \u00cdcones", "T20 Oceano*",
            "T21 AMOLED*", "T22 Sidebar", "T23 Cantos", "T24 Neon Glow*", "T25 Minimal*",
            "T26 Synthwave*"
        };
        int cols = 5, rows = 6;
        int cellW = 280, cellH = 180, pad = 12;
        BufferedImage sheet = new BufferedImage(cols * (cellW + pad) + pad, rows * (cellH + pad) + pad, BufferedImage.TYPE_INT_RGB);
        Graphics2D sg = sheet.createGraphics();
        setupHQ(sg);
        sg.setColor(new Color(0x0B, 0x0F, 0x1A));
        sg.fillRect(0, 0, sheet.getWidth(), sheet.getHeight());
        for (int i = 0; i < 26; i++) {
            int r = i / cols;
            int c = i % cols;
            int x = pad + c * (cellW + pad);
            int y = pad + r * (cellH + pad);
            boolean isCustom = isCustomTheme(i + 1);
            sg.drawImage(previews[i], x, y, cellW, 157, null);
            sg.setColor(i == 23 ? new Color(0xFF, 0x2D, 0x55) : (isCustom ? new Color(0x10, 0xB9, 0x81) : new Color(0x30, 0x3D, 0x58)));
            sg.setStroke(new BasicStroke(isCustom ? 2.8f : 1.3f));
            sg.drawRect(x, y, cellW, 157);
            sg.setColor(isCustom ? new Color(0xA7, 0xF3, 0xD0) : Color.WHITE);
            sg.setFont(new Font("SansSerif", Font.BOLD, 12));
            sg.drawString(labels[i], x + 4, y + 174);
        }
        sg.dispose();
        saveJpg(sheet, CONTACT_SHEET, 0.90f);
        System.out.println("Saved v4.9 contact sheet: " + CONTACT_SHEET.getAbsolutePath());
    }

    private static boolean isCustomTheme(int t) {
        return t == 8 || t == 9 || t == 11 || t == 18 || t == 20 || t == 21 || t == 24 || t == 25 || t == 26;
    }

    // =========================================================================
    // 8 NEW CUSTOM THEME BACKGROUNDS (1280 x 720)
    // =========================================================================

    private static BufferedImage renderBgEmeraldMatrix(int w, int h) {
        BufferedImage img = new BufferedImage(w, h, BufferedImage.TYPE_INT_RGB);
        Graphics2D g = img.createGraphics();
        setupHQ(g);
        g.setPaint(new LinearGradientPaint(0, 0, w, h, new float[]{0f, 0.55f, 1f},
                new Color[]{new Color(0x03, 0x0E, 0x0A), new Color(0x06, 0x1A, 0x13), new Color(0x03, 0x0B, 0x0D)}));
        g.fillRect(0, 0, w, h);
        // Subtle architectural matrix grid lines
        g.setColor(new Color(16, 185, 129, 18));
        g.setStroke(new BasicStroke(1f));
        for (int x = 0; x < w; x += 64) g.drawLine(x, 0, x, h);
        for (int y = 0; y < h; y += 64) g.drawLine(0, y, w, y);
        // Ambient emerald + teal radial glows
        g.setPaint(new RadialGradientPaint(new Point2D.Float(w * 0.16f, h * 0.25f), w * 0.48f,
                new float[]{0f, 0.55f, 1f},
                new Color[]{new Color(16, 185, 129, 90), new Color(6, 95, 70, 35), new Color(0, 0, 0, 0)}));
        g.fillRect(0, 0, w, h);
        g.setPaint(new RadialGradientPaint(new Point2D.Float(w * 0.88f, h * 0.82f), w * 0.46f,
                new float[]{0f, 1f},
                new Color[]{new Color(13, 148, 136, 78), new Color(0, 0, 0, 0)}));
        g.fillRect(0, 0, w, h);
        g.dispose();
        return img;
    }

    private static BufferedImage renderBgCinemaCrimson(int w, int h) {
        BufferedImage img = new BufferedImage(w, h, BufferedImage.TYPE_INT_RGB);
        Graphics2D g = img.createGraphics();
        setupHQ(g);
        g.setPaint(new LinearGradientPaint(0, 0, 0, h, new float[]{0f, 0.5f, 1f},
                new Color[]{new Color(0x16, 0x06, 0x0B), new Color(0x0C, 0x04, 0x08), new Color(0x06, 0x02, 0x05)}));
        g.fillRect(0, 0, w, h);
        // Theater spotlight top center
        g.setPaint(new RadialGradientPaint(new Point2D.Float(w * 0.50f, h * 0.12f), w * 0.62f,
                new float[]{0f, 0.5f, 1f},
                new Color[]{new Color(225, 29, 72, 95), new Color(136, 19, 55, 42), new Color(0, 0, 0, 0)}));
        g.fillRect(0, 0, w, h);
        // Warm ruby floor reflection
        g.setPaint(new RadialGradientPaint(new Point2D.Float(w * 0.50f, h * 0.95f), w * 0.55f,
                new float[]{0f, 1f},
                new Color[]{new Color(190, 18, 60, 58), new Color(0, 0, 0, 0)}));
        g.fillRect(0, 0, w, h);
        g.dispose();
        return img;
    }

    private static BufferedImage renderBgGoldImperial(int w, int h) {
        BufferedImage img = new BufferedImage(w, h, BufferedImage.TYPE_INT_RGB);
        Graphics2D g = img.createGraphics();
        setupHQ(g);
        g.setPaint(new LinearGradientPaint(0, 0, w, h, new float[]{0f, 0.5f, 1f},
                new Color[]{new Color(0x0D, 0x0A, 0x06), new Color(0x14, 0x10, 0x0A), new Color(0x09, 0x07, 0x05)}));
        g.fillRect(0, 0, w, h);
        // Diagonal luxury gold rays
        g.setPaint(new RadialGradientPaint(new Point2D.Float(w * 0.80f, h * 0.18f), w * 0.55f,
                new float[]{0f, 0.5f, 1f},
                new Color[]{new Color(245, 158, 11, 88), new Color(180, 83, 9, 34), new Color(0, 0, 0, 0)}));
        g.fillRect(0, 0, w, h);
        g.setPaint(new RadialGradientPaint(new Point2D.Float(w * 0.18f, h * 0.85f), w * 0.45f,
                new float[]{0f, 1f},
                new Color[]{new Color(217, 119, 6, 52), new Color(0, 0, 0, 0)}));
        g.fillRect(0, 0, w, h);
        // Fine gold architectural diagonal hairline
        g.setColor(new Color(253, 230, 138, 22));
        g.setStroke(new BasicStroke(1.5f));
        g.drawLine((int)(w * 0.30f), 0, (int)(w * 0.30f), h);
        g.dispose();
        return img;
    }

    private static BufferedImage renderBgAuroraCyber(int w, int h) {
        BufferedImage img = new BufferedImage(w, h, BufferedImage.TYPE_INT_RGB);
        Graphics2D g = img.createGraphics();
        setupHQ(g);
        g.setPaint(new LinearGradientPaint(0, 0, w, h, new float[]{0f, 0.5f, 1f},
                new Color[]{new Color(0x05, 0x08, 0x18), new Color(0x09, 0x0C, 0x24), new Color(0x06, 0x08, 0x18)}));
        g.fillRect(0, 0, w, h);
        // Northern lights cyan + purple + emerald aurora ribbons
        g.setPaint(new RadialGradientPaint(new Point2D.Float(w * 0.22f, h * 0.22f), w * 0.52f,
                new float[]{0f, 0.55f, 1f},
                new Color[]{new Color(6, 182, 212, 95), new Color(14, 116, 144, 38), new Color(0, 0, 0, 0)}));
        g.fillRect(0, 0, w, h);
        g.setPaint(new RadialGradientPaint(new Point2D.Float(w * 0.78f, h * 0.30f), w * 0.50f,
                new float[]{0f, 0.55f, 1f},
                new Color[]{new Color(168, 85, 247, 92), new Color(107, 33, 168, 35), new Color(0, 0, 0, 0)}));
        g.fillRect(0, 0, w, h);
        g.setPaint(new RadialGradientPaint(new Point2D.Float(w * 0.52f, h * 0.90f), w * 0.45f,
                new float[]{0f, 1f},
                new Color[]{new Color(34, 211, 238, 52), new Color(0, 0, 0, 0)}));
        g.fillRect(0, 0, w, h);
        g.dispose();
        return img;
    }

    private static BufferedImage renderBgOceanGlass(int w, int h) {
        BufferedImage img = new BufferedImage(w, h, BufferedImage.TYPE_INT_RGB);
        Graphics2D g = img.createGraphics();
        setupHQ(g);
        g.setPaint(new LinearGradientPaint(0, 0, 0, h, new float[]{0f, 0.55f, 1f},
                new Color[]{new Color(0x06, 0x16, 0x2E), new Color(0x04, 0x0E, 0x20), new Color(0x02, 0x08, 0x14)}));
        g.fillRect(0, 0, w, h);
        // Deep water sunlight caustics from top
        g.setPaint(new RadialGradientPaint(new Point2D.Float(w * 0.50f, -h * 0.10f), w * 0.72f,
                new float[]{0f, 0.5f, 1f},
                new Color[]{new Color(56, 189, 248, 105), new Color(37, 99, 235, 45), new Color(0, 0, 0, 0)}));
        g.fillRect(0, 0, w, h);
        // Soft ocean waves silhouettes
        g.setColor(new Color(56, 189, 248, 18));
        Path2D wave = new Path2D.Float();
        wave.moveTo(0, h * 0.78f);
        wave.curveTo(w * 0.30f, h * 0.68f, w * 0.65f, h * 0.88f, w, h * 0.74f);
        wave.lineTo(w, h);
        wave.lineTo(0, h);
        wave.closePath();
        g.fill(wave);
        g.dispose();
        return img;
    }

    private static BufferedImage renderBgSunsetAmoled(int w, int h) {
        BufferedImage img = new BufferedImage(w, h, BufferedImage.TYPE_INT_RGB);
        Graphics2D g = img.createGraphics();
        setupHQ(g);
        // True OLED pure black base
        g.setColor(Color.BLACK);
        g.fillRect(0, 0, w, h);
        // Subtle fiery sunset horizon glow at bottom-right and top-left
        g.setPaint(new RadialGradientPaint(new Point2D.Float(w * 0.14f, h * 0.18f), w * 0.44f,
                new float[]{0f, 0.55f, 1f},
                new Color[]{new Color(249, 115, 22, 76), new Color(194, 65, 12, 24), new Color(0, 0, 0, 0)}));
        g.fillRect(0, 0, w, h);
        g.setPaint(new RadialGradientPaint(new Point2D.Float(w * 0.86f, h * 0.85f), w * 0.48f,
                new float[]{0f, 0.55f, 1f},
                new Color[]{new Color(236, 72, 153, 72), new Color(157, 23, 77, 22), new Color(0, 0, 0, 0)}));
        g.fillRect(0, 0, w, h);
        g.dispose();
        return img;
    }

    private static BufferedImage renderBgAppleMinimal(int w, int h) {
        BufferedImage img = new BufferedImage(w, h, BufferedImage.TYPE_INT_RGB);
        Graphics2D g = img.createGraphics();
        setupHQ(g);
        g.setPaint(new LinearGradientPaint(0, 0, w, h, new float[]{0f, 0.5f, 1f},
                new Color[]{new Color(0x0E, 0x13, 0x1D), new Color(0x0B, 0x0F, 0x17), new Color(0x12, 0x18, 0x24)}));
        g.fillRect(0, 0, w, h);
        // Ultra-subtle frosted studio platinum vignette
        g.setPaint(new RadialGradientPaint(new Point2D.Float(w * 0.50f, h * 0.35f), w * 0.65f,
                new float[]{0f, 0.6f, 1f},
                new Color[]{new Color(148, 163, 184, 52), new Color(59, 130, 246, 22), new Color(0, 0, 0, 0)}));
        g.fillRect(0, 0, w, h);
        g.dispose();
        return img;
    }

    private static BufferedImage renderBgSynthwavePurple(int w, int h) {
        BufferedImage img = new BufferedImage(w, h, BufferedImage.TYPE_INT_RGB);
        Graphics2D g = img.createGraphics();
        setupHQ(g);
        g.setPaint(new LinearGradientPaint(0, 0, 0, h, new float[]{0f, 0.58f, 1f},
                new Color[]{new Color(0x09, 0x04, 0x18), new Color(0x16, 0x07, 0x2D), new Color(0x0C, 0x04, 0x1A)}));
        g.fillRect(0, 0, w, h);
        // Neon synthwave sun horizon glow
        g.setPaint(new RadialGradientPaint(new Point2D.Float(w * 0.50f, h * 0.62f), w * 0.52f,
                new float[]{0f, 0.5f, 1f},
                new Color[]{new Color(217, 70, 239, 108), new Color(99, 102, 241, 45), new Color(0, 0, 0, 0)}));
        g.fillRect(0, 0, w, h);
        // Subtle perspective grid on lower third
        int hy = (int)(h * 0.66f);
        g.setColor(new Color(217, 70, 239, 32));
        g.setStroke(new BasicStroke(1.2f));
        for (int i = 0; i < 6; i++) {
            int gy = hy + (int)(Math.pow((i + 1) / 6.0, 1.55) * (h - hy));
            g.drawLine(0, gy, w, gy);
        }
        for (int i = -6; i <= 6; i++) {
            int topX = w / 2 + i * 65;
            int botX = w / 2 + i * 240;
            g.drawLine(topX, hy, botX, h);
        }
        g.dispose();
        return img;
    }

    // =========================================================================
    // 8 NEW CUSTOM THEME 16:9 PREVIEW RENDERERS (400 x 225)
    // =========================================================================

    private static void drawCustomHeader(Graphics2D g, int w, Color accent, String brand) {
        // Glowing accent play icon + title + live clock
        Polygon p = new Polygon(new int[]{18, 18, 30}, new int[]{14, 28, 21}, 3);
        g.setColor(accent);
        g.fillPolygon(p);
        g.setColor(Color.WHITE);
        g.setFont(new Font("SansSerif", Font.BOLD, 12));
        g.drawString(brand, 36, 26);
        g.setFont(new Font("SansSerif", Font.BOLD, 11));
        g.setColor(new Color(220, 232, 248));
        g.drawString("19:45", w - 46, 26);
    }

    private static void drawGradCard(Graphics2D g, int x, int y, int w, int h, int rad,
            Color c1, Color c2, Color border, boolean focused, String label, int iconKind) {
        g.setPaint(new LinearGradientPaint(x, y, x + w, y + h, new float[]{0f, 1f}, new Color[]{c1, c2}));
        g.fillRoundRect(x, y, w, h, rad, rad);
        // Subtle specular highlight
        g.setPaint(new LinearGradientPaint(x, y, x, y + h * 0.4f,
                new float[]{0f, 1f}, new Color[]{new Color(255, 255, 255, 34), new Color(255, 255, 255, 0)}));
        g.fillRoundRect(x, y, w, h, rad, rad);
        g.setColor(focused ? Color.WHITE : border);
        g.setStroke(new BasicStroke(focused ? 2.4f : 1.2f));
        g.drawRoundRect(x, y, w, h, rad, rad);
        // Vector icon + label
        g.setColor(Color.WHITE);
        g.setStroke(new BasicStroke(1.8f, BasicStroke.CAP_ROUND, BasicStroke.JOIN_ROUND));
        int ix = x + w / 2;
        int iy = y + h / 2 - (h > 55 ? 8 : 4);
        drawMiniIcon(g, ix, iy, iconKind, h > 70 ? 11 : 8);
        g.setFont(new Font("SansSerif", Font.BOLD, h > 65 ? 10 : 8));
        FontMetrics fm = g.getFontMetrics();
        g.drawString(label, x + (w - fm.stringWidth(label)) / 2, y + h - (h > 65 ? 12 : 7));
    }

    private static void drawMiniIcon(Graphics2D g, int ix, int iy, int kind, int r) {
        if (kind == 0) { // TV
            g.drawRoundRect(ix - r, iy - (r * 2 / 3), r * 2, r * 4 / 3, 3, 3);
            g.drawLine(ix - r / 2, iy - r, ix, iy - (r * 2 / 3));
            g.drawLine(ix + r / 2, iy - r, ix, iy - (r * 2 / 3));
        } else if (kind == 1) { // Play circle
            g.drawOval(ix - r, iy - r, r * 2, r * 2);
            Polygon tri = new Polygon(new int[]{ix - r / 3, ix - r / 3, ix + r / 2},
                    new int[]{iy - r / 2, iy + r / 2, iy}, 3);
            g.fillPolygon(tri);
        } else if (kind == 2) { // Series clapper
            g.drawRoundRect(ix - r, iy - r + 2, r * 2, r * 2 - 4, 3, 3);
            g.drawLine(ix - r, iy - 2, ix + r, iy - 2);
        } else if (kind == 3) { // Themes palette
            g.drawOval(ix - r, iy - r + 1, r * 2, r * 2 - 2);
            g.fillOval(ix - 4, iy - 3, 3, 3);
            g.fillOval(ix + 1, iy - 4, 3, 3);
            g.fillOval(ix + 3, iy + 1, 3, 3);
        } else { // Playlist / Gear
            g.drawRoundRect(ix - r, iy - r / 2, r * 2, r, 3, 3);
            g.drawLine(ix - r / 2, iy + r - 2, ix + r / 2, iy + r - 2);
        }
    }

    // T8: Esmeralda Matrix — Split Hero Bento (Big Live left + 2x2 right)
    private static BufferedImage renderPreviewT8Emerald(int w, int h, BufferedImage bg) {
        BufferedImage img = new BufferedImage(w, h, BufferedImage.TYPE_INT_RGB);
        Graphics2D g = img.createGraphics();
        setupHQ(g);
        g.drawImage(bg, 0, 0, w, h, null);
        drawCustomHeader(g, w, new Color(0x10, 0xB9, 0x81), "IBO Player Pro");
        // Big Left Hero: Canais
        drawGradCard(g, 18, 42, 152, 134, 14, new Color(0x05, 0x96, 0x69), new Color(0x06, 0x4E, 0x3B),
                new Color(0x34, 0xD3, 0x99), true, "Canais ao Vivo", 0);
        // Right 2x2 Bento
        drawGradCard(g, 178, 42, 98, 63, 12, new Color(0x0D, 0x94, 0x88), new Color(0x11, 0x3E, 0x42),
                new Color(0x2D, 0xD4, 0xBF, 170), false, "Filmes", 1);
        drawGradCard(g, 284, 42, 98, 63, 12, new Color(0x04, 0x78, 0x57), new Color(0x0E, 0x2F, 0x28),
                new Color(0x34, 0xD3, 0x99, 150), false, "S\u00e9ries", 2);
        drawGradCard(g, 178, 113, 98, 63, 12, new Color(0x0F, 0x3B, 0x32), new Color(0x08, 0x1F, 0x1B),
                new Color(0x10, 0xB9, 0x81, 140), false, "Temas", 3);
        drawGradCard(g, 284, 113, 98, 63, 12, new Color(0x0F, 0x3B, 0x32), new Color(0x08, 0x1F, 0x1B),
                new Color(0x10, 0xB9, 0x81, 140), false, "Playlists", 4);
        // Bottom dock
        drawGlassPill(g, 18, h - 34, 68, 20, "Recarregar");
        drawGlassPill(g, 92, h - 34, 44, 20, "Sair");
        drawGlassIconBtn(g, w - 74, h - 34, 22, 22, 0);
        drawGlassIconBtn(g, w - 42, h - 34, 22, 22, 2);
        g.dispose();
        return img;
    }

    // T9: Cinema Crimson — 3 Tall Theater Posters + Centered Floating Dock
    private static BufferedImage renderPreviewT9Crimson(int w, int h, BufferedImage bg) {
        BufferedImage img = new BufferedImage(w, h, BufferedImage.TYPE_INT_RGB);
        Graphics2D g = img.createGraphics();
        setupHQ(g);
        g.drawImage(bg, 0, 0, w, h, null);
        drawCustomHeader(g, w, new Color(0xE1, 0x1D, 0x48), "IBO Cinema");
        // 3 tall poster cards centered
        drawGradCard(g, 48, 42, 92, 126, 14, new Color(0xBE, 0x12, 0x3C), new Color(0x3B, 0x07, 0x18),
                new Color(0xFB, 0x71, 0x85), true, "Canais", 0);
        drawGradCard(g, 154, 42, 92, 126, 14, new Color(0x9F, 0x12, 0x39), new Color(0x28, 0x06, 0x12),
                new Color(0xE1, 0x1D, 0x48, 170), false, "Filmes", 1);
        drawGradCard(g, 260, 42, 92, 126, 14, new Color(0x88, 0x13, 0x37), new Color(0x1F, 0x05, 0x10),
                new Color(0xE1, 0x1D, 0x48, 170), false, "S\u00e9ries", 2);
        // Centered floating pill dock
        g.setColor(new Color(40, 12, 22, 225));
        g.fillRoundRect(58, h - 38, 284, 26, 13, 13);
        g.setColor(new Color(225, 29, 72, 130));
        g.setStroke(new BasicStroke(1f));
        g.drawRoundRect(58, h - 38, 284, 26, 13, 13);
        String[] dock = {"Temas", "Lista", "Buscar", "Ajustes", "Sair"};
        for (int i = 0; i < dock.length; i++) {
            g.setColor(new Color(255, 225, 232));
            g.setFont(new Font("SansSerif", Font.BOLD, 8));
            g.drawString(dock[i], 72 + i * 54, h - 22);
        }
        g.dispose();
        return img;
    }

    // T11: Ouro Imperial — Luxury Left Sidebar + Right Hero Clock & Quick Tiles
    private static BufferedImage renderPreviewT11Gold(int w, int h, BufferedImage bg) {
        BufferedImage img = new BufferedImage(w, h, BufferedImage.TYPE_INT_RGB);
        Graphics2D g = img.createGraphics();
        setupHQ(g);
        g.drawImage(bg, 0, 0, w, h, null);
        // Left luxury sidebar panel
        g.setColor(new Color(22, 17, 11, 235));
        g.fillRect(0, 0, 128, h);
        g.setColor(new Color(245, 158, 11, 140));
        g.setStroke(new BasicStroke(1.5f));
        g.drawLine(128, 0, 128, h);
        // Gold brand top-left
        g.setColor(new Color(0xFB, 0xBF, 0x24));
        g.setFont(new Font("SansSerif", Font.BOLD, 11));
        g.drawString("IBO IMPERIAL", 14, 26);
        String[] nav = {"Canais ao Vivo", "Filmes", "S\u00e9ries", "Temas", "Ajustes"};
        for (int i = 0; i < nav.length; i++) {
            int ny = 42 + i * 33;
            g.setColor(i == 0 ? new Color(245, 158, 11, 220) : new Color(36, 28, 18, 220));
            g.fillRoundRect(12, ny, 104, 26, 8, 8);
            g.setColor(i == 0 ? new Color(0xFE, 0xF3, 0xC7) : new Color(245, 158, 11, 90));
            g.drawRoundRect(12, ny, 104, 26, 8, 8);
            g.setColor(i == 0 ? new Color(0x14, 0x0E, 0x06) : new Color(0xFE, 0xF3, 0xC7));
            g.setFont(new Font("SansSerif", Font.BOLD, 9));
            g.drawString(nav[i], 22, ny + 16);
        }
        // Right grand clock showcase + 4 quick gold tiles
        g.setColor(new Color(0xFD, 0xE6, 0x8A));
        g.setFont(new Font("SansSerif", Font.BOLD, 34));
        g.drawString("19:45", 156, 78);
        g.setColor(new Color(0xD9, 0xB9, 0x7A));
        g.setFont(new Font("SansSerif", Font.BOLD, 10));
        g.drawString("DEZ 03  \u2022  IBO PLAYER PRO", 158, 96);
        drawGradCard(g, 152, 118, 106, 40, 10, new Color(0x33, 0x26, 0x12), new Color(0x1B, 0x14, 0x0B),
                new Color(0xF5, 0x9E, 0x0B, 170), false, "Playlists", 4);
        drawGradCard(g, 268, 118, 106, 40, 10, new Color(0x33, 0x26, 0x12), new Color(0x1B, 0x14, 0x0B),
                new Color(0xF5, 0x9E, 0x0B, 170), false, "Buscar", 1);
        drawGradCard(g, 152, 166, 106, 40, 10, new Color(0x28, 0x1E, 0x0F), new Color(0x16, 0x10, 0x08),
                new Color(0xF5, 0x9E, 0x0B, 130), false, "Recarregar", 0);
        drawGradCard(g, 268, 166, 106, 40, 10, new Color(0x28, 0x1E, 0x0F), new Color(0x16, 0x10, 0x08),
                new Color(0xF5, 0x9E, 0x0B, 130), false, "Sair", 2);
        g.dispose();
        return img;
    }

    // T18: Aurora Cyber — 2x2 Wide Panoramic Neon Glass Grid
    private static BufferedImage renderPreviewT18Aurora(int w, int h, BufferedImage bg) {
        BufferedImage img = new BufferedImage(w, h, BufferedImage.TYPE_INT_RGB);
        Graphics2D g = img.createGraphics();
        setupHQ(g);
        g.drawImage(bg, 0, 0, w, h, null);
        drawCustomHeader(g, w, new Color(0x06, 0xB6, 0xD4), "IBO Aurora");
        drawGradCard(g, 20, 42, 174, 64, 14, new Color(0x08, 0x91, 0xB2), new Color(0x1E, 0x1B, 0x4B),
                new Color(0x22, 0xD3, 0xEE), true, "Canais ao Vivo", 0);
        drawGradCard(g, 206, 42, 174, 64, 14, new Color(0x7E, 0x22, 0xCE), new Color(0x1E, 0x1B, 0x4B),
                new Color(0xC0, 0x84, 0xFC, 180), false, "Filmes", 1);
        drawGradCard(g, 20, 114, 174, 64, 14, new Color(0x25, 0x63, 0xEB), new Color(0x17, 0x14, 0x42),
                new Color(0x38, 0xBD, 0xF8, 170), false, "S\u00e9ries", 2);
        drawGradCard(g, 206, 114, 174, 64, 14, new Color(0x0D, 0x94, 0x88), new Color(0x3B, 0x07, 0x64),
                new Color(0x22, 0xD3, 0xEE, 170), false, "Temas", 3);
        drawGlassPill(g, 20, h - 34, 68, 20, "Recarregar");
        drawGlassPill(g, 94, h - 34, 44, 20, "Sair");
        drawGlassIconBtn(g, w - 102, h - 34, 22, 22, 0);
        drawGlassIconBtn(g, w - 74, h - 34, 22, 22, 1);
        drawGlassIconBtn(g, w - 44, h - 34, 22, 22, 2);
        g.dispose();
        return img;
    }

    // T20: Oceano Glass — Floating Header Bar + 4 Tall Ocean Pillars
    private static BufferedImage renderPreviewT20Ocean(int w, int h, BufferedImage bg) {
        BufferedImage img = new BufferedImage(w, h, BufferedImage.TYPE_INT_RGB);
        Graphics2D g = img.createGraphics();
        setupHQ(g);
        g.drawImage(bg, 0, 0, w, h, null);
        // Floating top frosted header bar
        g.setColor(new Color(10, 32, 62, 215));
        g.fillRoundRect(16, 10, w - 32, 28, 14, 14);
        g.setColor(new Color(56, 189, 248, 120));
        g.drawRoundRect(16, 10, w - 32, 28, 14, 14);
        g.setColor(Color.WHITE);
        g.setFont(new Font("SansSerif", Font.BOLD, 10));
        g.drawString("IBO Oceano", 28, 28);
        g.setColor(new Color(0x7D, 0xD3, 0xFC));
        g.drawString("19:45", w - 58, 28);
        // 4 Tall Vertical Ocean Glass Pillars
        drawGradCard(g, 18, 48, 84, 134, 16, new Color(0x02, 0x84, 0xC7), new Color(0x0C, 0x24, 0x48),
                new Color(0x7D, 0xD3, 0xFC), true, "Canais", 0);
        drawGradCard(g, 111, 48, 84, 134, 16, new Color(0x1D, 0x4E, 0xD8), new Color(0x0A, 0x1E, 0x42),
                new Color(0x60, 0xA5, 0xFA, 170), false, "Filmes", 1);
        drawGradCard(g, 204, 48, 84, 134, 16, new Color(0x03, 0x69, 0xA1), new Color(0x09, 0x20, 0x3D),
                new Color(0x38, 0xBD, 0xF8, 170), false, "S\u00e9ries", 2);
        drawGradCard(g, 297, 48, 84, 134, 16, new Color(0x0E, 0x74, 0x90), new Color(0x08, 0x20, 0x34),
                new Color(0x22, 0xD3, 0xEE, 170), false, "Temas", 3);
        drawGlassPill(g, 18, h - 30, 68, 18, "Recarregar");
        drawGlassPill(g, 92, h - 30, 56, 18, "Playlists");
        drawGlassPill(g, w - 122, h - 30, 54, 18, "Ajustes");
        drawGlassPill(g, w - 62, h - 30, 44, 18, "Sair");
        g.dispose();
        return img;
    }

    // T21: Pôr do Sol AMOLED — Pure True-Black OLED Asymmetric (2 wide top + 3 bottom)
    private static BufferedImage renderPreviewT21Amoled(int w, int h, BufferedImage bg) {
        BufferedImage img = new BufferedImage(w, h, BufferedImage.TYPE_INT_RGB);
        Graphics2D g = img.createGraphics();
        setupHQ(g);
        g.drawImage(bg, 0, 0, w, h, null);
        drawCustomHeader(g, w, new Color(0xF9, 0x73, 0x16), "IBO AMOLED");
        // Top 2 wide fiery sunset hero cards
        drawGradCard(g, 20, 42, 174, 78, 16, new Color(0xEA, 0x58, 0x0C), new Color(0x9D, 0x17, 0x4D),
                new Color(0xFB, 0x92, 0x3C), true, "Canais ao Vivo", 0);
        drawGradCard(g, 206, 42, 174, 78, 16, new Color(0xDB, 0x27, 0x77), new Color(0x7C, 0x2D, 0x12),
                new Color(0xF4, 0x72, 0xB6, 190), false, "Filmes", 1);
        // Bottom 3 sleek OLED cards
        drawGradCard(g, 20, 128, 114, 54, 12, new Color(0x1E, 0x10, 0x18), new Color(0x0B, 0x06, 0x0A),
                new Color(0xFB, 0x71, 0x85, 175), false, "S\u00e9ries", 2);
        drawGradCard(g, 143, 128, 114, 54, 12, new Color(0x1E, 0x10, 0x18), new Color(0x0B, 0x06, 0x0A),
                new Color(0xF9, 0x73, 0x16, 175), false, "Temas", 3);
        drawGradCard(g, 266, 128, 114, 54, 12, new Color(0x1E, 0x10, 0x18), new Color(0x0B, 0x06, 0x0A),
                new Color(0xEC, 0x48, 0x99, 175), false, "Playlists", 4);
        drawGlassPill(g, 20, h - 30, 68, 18, "Recarregar");
        drawGlassPill(g, 94, h - 30, 44, 18, "Sair");
        drawGlassIconBtn(g, w - 74, h - 32, 22, 20, 0);
        drawGlassIconBtn(g, w - 44, h - 32, 22, 20, 2);
        g.dispose();
        return img;
    }

    // T25: Apple TV Minimal — Frosted Graphite Stage + Bottom Floating Dock
    private static BufferedImage renderPreviewT25Minimal(int w, int h, BufferedImage bg) {
        BufferedImage img = new BufferedImage(w, h, BufferedImage.TYPE_INT_RGB);
        Graphics2D g = img.createGraphics();
        setupHQ(g);
        g.drawImage(bg, 0, 0, w, h, null);
        drawCustomHeader(g, w, new Color(0x60, 0xA5, 0xFA), "IBO TV");
        // 3 Wide minimalist frosted glass cards
        drawGradCard(g, 20, 56, 114, 100, 16, new Color(0x27, 0x33, 0x4A), new Color(0x17, 0x1E, 0x2C),
                new Color(0xE2, 0xE8, 0xF0), true, "Canais", 0);
        drawGradCard(g, 143, 56, 114, 100, 16, new Color(0x1F, 0x29, 0x3D), new Color(0x14, 0x1A, 0x26),
                new Color(0x94, 0xA3, 0xB8, 130), false, "Filmes", 1);
        drawGradCard(g, 266, 56, 114, 100, 16, new Color(0x1F, 0x29, 0x3D), new Color(0x14, 0x1A, 0x26),
                new Color(0x94, 0xA3, 0xB8, 130), false, "S\u00e9ries", 2);
        // Centered Apple TV frosted capsule dock
        g.setColor(new Color(30, 38, 54, 215));
        g.fillRoundRect(50, h - 42, 300, 28, 14, 14);
        g.setColor(new Color(226, 232, 240, 85));
        g.drawRoundRect(50, h - 42, 300, 28, 14, 14);
        String[] dock = {"Temas", "Buscar", "Lista", "Recarregar", "Ajustes"};
        for (int i = 0; i < dock.length; i++) {
            g.setColor(new Color(226, 232, 240));
            g.setFont(new Font("SansSerif", Font.BOLD, 8));
            g.drawString(dock[i], 64 + i * 56, h - 25);
        }
        g.dispose();
        return img;
    }

    // T26: Roxo Synthwave — Dual-Row Retro-Futuristic Stage
    private static BufferedImage renderPreviewT26Synthwave(int w, int h, BufferedImage bg) {
        BufferedImage img = new BufferedImage(w, h, BufferedImage.TYPE_INT_RGB);
        Graphics2D g = img.createGraphics();
        setupHQ(g);
        g.drawImage(bg, 0, 0, w, h, null);
        drawCustomHeader(g, w, new Color(0xD9, 0x46, 0xEF), "IBO Synthwave");
        // Giant VOD Top Stage (Filmes & Series)
        drawGradCard(g, 20, 42, 174, 82, 14, new Color(0xC0, 0x26, 0xD3), new Color(0x31, 0x10, 0x5E),
                new Color(0xF0, 0xAB, 0xFC), true, "Filmes", 1);
        drawGradCard(g, 206, 42, 174, 82, 14, new Color(0x4F, 0x46, 0xE5), new Color(0x2E, 0x10, 0x65),
                new Color(0xA5, 0xB4, 0xFC, 190), false, "S\u00e9ries", 2);
        // Bottom 3 synthwave neon cards (Canais, Temas, Ajustes)
        drawGradCard(g, 20, 132, 114, 52, 12, new Color(0x70, 0x1A, 0x75), new Color(0x1E, 0x0B, 0x3A),
                new Color(0xE8, 0x79, 0xF9, 175), false, "Canais", 0);
        drawGradCard(g, 143, 132, 114, 52, 12, new Color(0x58, 0x1C, 0x87), new Color(0x1B, 0x0A, 0x36),
                new Color(0xC0, 0x84, 0xFC, 175), false, "Temas", 3);
        drawGradCard(g, 266, 132, 114, 52, 12, new Color(0x37, 0x30, 0xA3), new Color(0x17, 0x0D, 0x38),
                new Color(0x81, 0x8C, 0xF8, 175), false, "Ajustes", 4);
        drawGlassPill(g, 20, h - 28, 68, 18, "Recarregar");
        drawGlassPill(g, 94, h - 28, 56, 18, "Playlists");
        drawGlassPill(g, w - 108, h - 28, 46, 18, "Buscar");
        drawGlassPill(g, w - 56, h - 28, 38, 18, "Sair");
        g.dispose();
        return img;
    }

    // =========================================================================
    // THEME 24 NEON GLOW + CLASSIC LEGACY PREVIEW RENDERERS
    // =========================================================================

    private static BufferedImage renderTheme24Background(int w, int h) {
        BufferedImage img = new BufferedImage(w, h, BufferedImage.TYPE_INT_RGB);
        Graphics2D g = img.createGraphics();
        setupHQ(g);
        g.setPaint(new LinearGradientPaint(0, 0, w, h,
                new float[]{0f, 0.5f, 1f},
                new Color[]{new Color(0x06, 0x08, 0x10), new Color(0x0A, 0x0E, 0x1B), new Color(0x05, 0x09, 0x14)}));
        g.fillRect(0, 0, w, h);
        g.setPaint(new RadialGradientPaint(new Point2D.Float(w * 0.08f, h * 0.42f), w * 0.50f,
                new float[]{0f, 0.45f, 1f},
                new Color[]{new Color(220, 22, 68, 92), new Color(150, 18, 80, 38), new Color(10, 14, 27, 0)}));
        g.fillRect(0, 0, w, h);
        g.setPaint(new RadialGradientPaint(new Point2D.Float(w * 0.92f, h * 0.52f), w * 0.50f,
                new float[]{0f, 0.45f, 1f},
                new Color[]{new Color(0, 198, 228, 78), new Color(20, 96, 178, 32), new Color(10, 14, 27, 0)}));
        g.fillRect(0, 0, w, h);
        g.setPaint(new RadialGradientPaint(new Point2D.Float(w * 0.50f, h * 0.46f), w * 0.42f,
                new float[]{0f, 1f},
                new Color[]{new Color(120, 42, 220, 42), new Color(10, 14, 27, 0)}));
        g.fillRect(0, 0, w, h);
        g.dispose();
        return img;
    }

    private static BufferedImage renderNeonCard(
            int w, int h, Color cTopLeft, Color cMid, Color cTopRight, Color cBottom,
            boolean focused, Color glowColor) {
        BufferedImage img = new BufferedImage(w, h, BufferedImage.TYPE_INT_ARGB);
        Graphics2D g = img.createGraphics();
        setupHQ(g);
        int inset = focused ? 18 : 14;
        int cw = w - inset * 2;
        int ch = h - inset * 2;
        int rad = 52;
        if (focused) {
            for (int i = 14; i >= 2; i -= 2) {
                int alpha = Math.max(8, (16 - i) * 14);
                g.setColor(new Color(glowColor.getRed(), glowColor.getGreen(), glowColor.getBlue(), Math.min(180, alpha)));
                g.setStroke(new BasicStroke(i * 1.3f, BasicStroke.CAP_ROUND, BasicStroke.JOIN_ROUND));
                g.draw(new RoundRectangle2D.Float(inset, inset, cw, ch, rad, rad));
            }
        } else {
            g.setColor(new Color(0, 0, 0, 75));
            g.fill(new RoundRectangle2D.Float(inset, inset + 4, cw, ch, rad, rad));
        }
        Shape clip = new RoundRectangle2D.Float(inset, inset, cw, ch, rad, rad);
        Shape oldClip = g.getClip();
        g.setClip(clip);
        g.setPaint(new LinearGradientPaint(inset, inset, inset + cw, inset + ch,
                new float[]{0f, 0.52f, 1f}, new Color[]{cTopLeft, cMid, cBottom}));
        g.fillRect(inset, inset, cw, ch);
        g.setPaint(new RadialGradientPaint(new Point2D.Float(inset + cw * 0.90f, inset + ch * 0.14f), cw * 0.92f,
                new float[]{0f, 0.55f, 1f},
                new Color[]{
                        new Color(cTopRight.getRed(), cTopRight.getGreen(), cTopRight.getBlue(), 245),
                        new Color(cTopRight.getRed(), cTopRight.getGreen(), cTopRight.getBlue(), 110),
                        new Color(cTopRight.getRed(), cTopRight.getGreen(), cTopRight.getBlue(), 0)
                }));
        g.fillRect(inset, inset, cw, ch);
        g.setPaint(new RadialGradientPaint(new Point2D.Float(inset + cw * 0.12f, inset + ch * 0.88f), cw * 0.78f,
                new float[]{0f, 0.6f, 1f},
                new Color[]{
                        new Color(cTopLeft.getRed(), cTopLeft.getGreen(), cTopLeft.getBlue(), 195),
                        new Color(cBottom.getRed(), cBottom.getGreen(), cBottom.getBlue(), 80),
                        new Color(cBottom.getRed(), cBottom.getGreen(), cBottom.getBlue(), 0)
                }));
        g.fillRect(inset, inset, cw, ch);
        g.setPaint(new LinearGradientPaint(0, inset + ch * 0.55f, 0, inset + ch,
                new float[]{0f, 1f}, new Color[]{new Color(0, 0, 0, 0), new Color(6, 8, 18, 105)}));
        g.fillRect(inset, inset, cw, ch);
        g.setPaint(new LinearGradientPaint(0, inset, 0, inset + ch * 0.35f,
                new float[]{0f, 1f}, new Color[]{new Color(255, 255, 255, focused ? 52 : 34), new Color(255, 255, 255, 0)}));
        g.fillRect(inset, inset, cw, ch);
        g.setClip(oldClip);
        if (focused) {
            g.setColor(new Color(255, 255, 255, 235));
            g.setStroke(new BasicStroke(4.0f));
            g.draw(new RoundRectangle2D.Float(inset, inset, cw, ch, rad, rad));
        } else {
            g.setColor(new Color(255, 255, 255, 78));
            g.setStroke(new BasicStroke(2.0f));
            g.draw(new RoundRectangle2D.Float(inset + 0.5f, inset + 0.5f, cw - 1f, ch - 1f, rad, rad));
        }
        g.dispose();
        return img;
    }

    private static BufferedImage renderTheme24Preview(
            int w, int h, BufferedImage bg,
            BufferedImage c1, BufferedImage c2, BufferedImage c3, BufferedImage c4) {
        BufferedImage img = new BufferedImage(w, h, BufferedImage.TYPE_INT_RGB);
        Graphics2D g = img.createGraphics();
        setupHQ(g);
        g.drawImage(bg, 0, 0, w, h, null);
        drawNeonPlayLogo(g, 20, 16, 18);
        g.setColor(Color.WHITE);
        g.setFont(new Font("SansSerif", Font.BOLD, 14));
        g.drawString("IBO Player Pro", 44, 30);
        g.setFont(new Font("SansSerif", Font.PLAIN, 9));
        g.setColor(new Color(0xA8, 0xB3, 0xCF));
        g.drawString("DEZ 03", w - 82, 29);
        g.setFont(new Font("SansSerif", Font.BOLD, 13));
        g.setColor(Color.WHITE);
        g.drawString("19:45", w - 48, 30);
        BufferedImage[] cards = {c1, c2, c3, c4};
        String[] labels = {"Canais", "Filmes", "S\u00e9ries", "Temas"};
        int cardSize = 84, gap = 10;
        int startX = (w - (cardSize * 4 + gap * 3)) / 2;
        int cardY = 58;
        for (int i = 0; i < 4; i++) {
            int cx = startX + i * (cardSize + gap);
            int extra = (i == 0) ? 4 : 0;
            g.drawImage(cards[i], cx - extra / 2, cardY - extra / 2, cardSize + extra, cardSize + extra, null);
            g.setColor(Color.WHITE);
            g.setStroke(new BasicStroke(2.0f, BasicStroke.CAP_ROUND, BasicStroke.JOIN_ROUND));
            drawMiniIcon(g, cx + cardSize / 2, cardY + cardSize / 2 - 8, i, 11);
            g.setFont(new Font("SansSerif", Font.BOLD, 10));
            FontMetrics fm = g.getFontMetrics();
            g.drawString(labels[i], cx + (cardSize - fm.stringWidth(labels[i])) / 2, cardY + cardSize - 14);
        }
        drawGlassPill(g, 20, h - 38, 72, 22, "Recarregar");
        drawGlassPill(g, 98, h - 38, 46, 22, "Sair");
        int bx = w - 20 - 24;
        drawGlassIconBtn(g, bx - 60, h - 38, 24, 24, 0);
        drawGlassIconBtn(g, bx - 30, h - 38, 24, 24, 1);
        drawGlassIconBtn(g, bx, h - 38, 24, 24, 2);
        g.dispose();
        return img;
    }

    private static void drawNeonPlayLogo(Graphics2D g, int x, int y, int s) {
        g.setColor(new Color(235, 30, 68, 110));
        g.setStroke(new BasicStroke(4.5f, BasicStroke.CAP_ROUND, BasicStroke.JOIN_ROUND));
        Polygon p = new Polygon(new int[]{x + 2, x + 2, x + s}, new int[]{y, y + s, y + s / 2}, 3);
        g.drawPolygon(p);
        g.setColor(new Color(0xFF, 0x2A, 0x55));
        g.setStroke(new BasicStroke(2.0f, BasicStroke.CAP_ROUND, BasicStroke.JOIN_ROUND));
        g.drawPolygon(p);
    }

    private static void drawGlassPill(Graphics2D g, int x, int y, int w, int h, String txt) {
        g.setColor(new Color(28, 36, 54, 210));
        g.fillRoundRect(x, y, w, h, 8, 8);
        g.setColor(new Color(255, 255, 255, 58));
        g.setStroke(new BasicStroke(1f));
        g.drawRoundRect(x, y, w, h, 8, 8);
        g.setColor(new Color(0xD8, 0xE1, 0xF2));
        g.setFont(new Font("SansSerif", Font.BOLD, 8));
        FontMetrics fm = g.getFontMetrics();
        g.drawString(txt, x + (w - fm.stringWidth(txt)) / 2, y + (h + fm.getAscent()) / 2 - 1);
    }

    private static void drawGlassIconBtn(Graphics2D g, int x, int y, int w, int h, int kind) {
        g.setColor(new Color(28, 36, 54, 215));
        g.fillRoundRect(x, y, w, h, 7, 7);
        g.setColor(new Color(255, 255, 255, 65));
        g.setStroke(new BasicStroke(1f));
        g.drawRoundRect(x, y, w, h, 7, 7);
        g.setColor(Color.WHITE);
        g.setStroke(new BasicStroke(1.4f, BasicStroke.CAP_ROUND, BasicStroke.JOIN_ROUND));
        int cx = x + w / 2, cy = y + h / 2;
        if (kind == 0) {
            g.drawOval(cx - 5, cy - 5, 8, 8);
            g.drawLine(cx + 2, cy + 2, cx + 6, cy + 6);
        } else if (kind == 1) {
            g.drawRoundRect(cx - 6, cy - 4, 12, 8, 2, 2);
            g.drawLine(cx - 3, cy + 6, cx + 3, cy + 6);
        } else {
            g.drawOval(cx - 5, cy - 5, 10, 10);
            g.drawOval(cx - 2, cy - 2, 4, 4);
        }
    }

    private static BufferedImage renderLegacyThemePreview(
            int t, int w, int h,
            BufferedImage bg1, BufferedImage logo,
            BufferedImage canaisV, BufferedImage filmesV, BufferedImage seriesV,
            BufferedImage canaisVVV, BufferedImage filmesVVV, BufferedImage seriesVVV,
            BufferedImage canaisVVVV, BufferedImage filmesVVVV, BufferedImage seriesVVVV,
            BufferedImage canaisV3, BufferedImage filmesV3, BufferedImage seriesV3,
            BufferedImage catTv, BufferedImage catVod, BufferedImage catSer, BufferedImage catEpg,
            BufferedImage icTv, BufferedImage icMovie, BufferedImage icSeries) {

        BufferedImage img = new BufferedImage(w, h, BufferedImage.TYPE_INT_RGB);
        Graphics2D g = img.createGraphics();
        setupHQ(g);

        if (bg1 != null) {
            g.drawImage(bg1, 0, 0, w, h, null);
        } else {
            g.setColor(new Color(0x0B, 0x15, 0x30));
            g.fillRect(0, 0, w, h);
        }
        if (t == 2 || t == 6 || t == 7 || t == 13 || t == 14 || t == 15 || t == 16 || t == 19 || t == 23) {
            g.setPaint(new LinearGradientPaint(0, h, 0, 0,
                    new float[]{0f, 0.7f, 1f},
                    new Color[]{new Color(0, 0, 0, 190), new Color(0, 0, 0, 75), new Color(0, 0, 0, 20)}));
            g.fillRect(0, 0, w, h);
        } else {
            g.setColor(new Color(4, 10, 24, 85));
            g.fillRect(0, 0, w, h);
        }

        if (logo != null) {
            if (t == 1) {
                g.drawImage(logo, (w - 64) / 2, 16, 64, 28, null);
            } else {
                g.drawImage(logo, 16, 12, 56, 25, null);
            }
        }

        if (t != 1 && t != 17 && t != 22) {
            for (int u = 0; u < 4; u++) {
                g.setColor(new Color(20, 42, 85, 200));
                g.fillRoundRect(w - 16 - (4 - u) * 20, 14, 16, 16, 4, 4);
                g.setColor(new Color(140, 180, 255, 110));
                g.drawRoundRect(w - 16 - (4 - u) * 20, 14, 16, 16, 4, 4);
            }
        }

        switch (t) {
            case 1:
                drawTile(g, 34, 62, 102, 106, new Color(0x16, 0x35, 0x6E, 220), icTv, "CANAIS", true);
                drawTile(g, 144, 62, 56, 49, new Color(0x16, 0x35, 0x6E, 210), icMovie, "FILMES", false);
                drawTile(g, 208, 62, 56, 49, new Color(0x16, 0x35, 0x6E, 210), icSeries, "S\u00c9RIES", false);
                drawTile(g, 144, 119, 56, 49, new Color(0x16, 0x35, 0x6E, 210), null, "TEMAS", false);
                drawTile(g, 208, 119, 56, 49, new Color(0x16, 0x35, 0x6E, 210), null, "LISTA", false);
                drawStripBtn(g, 272, 62, 92, 30, "Ajustes");
                drawStripBtn(g, 272, 100, 92, 30, "Recarregar");
                drawStripBtn(g, 272, 138, 92, 30, "Sair");
                break;
            case 2:
                drawArtCard(g, 92, 66, 66, 114, canaisVVVV, "CANAIS", new Color(0xD4, 0xA2, 0x18), true);
                drawArtCard(g, 167, 66, 66, 114, filmesVVVV, "FILMES", new Color(0xB8, 0x24, 0xB8), false);
                drawArtCard(g, 242, 66, 66, 114, seriesVVVV, "S\u00c9RIES", new Color(0x28, 0x7A, 0xB8), false);
                break;
            case 3:
                drawStripBtn(g, 22, 60, 128, 28, "Canais ao Vivo");
                drawStripBtn(g, 22, 96, 128, 28, "Filmes");
                drawStripBtn(g, 22, 132, 128, 28, "S\u00e9ries");
                drawStripBtn(g, 22, 168, 128, 24, "Temas & Ajustes");
                drawInfoPanel(g, 166, 60, 210, 132, new Color(0x1B, 0x4E, 0x9C));
                break;
            case 4:
                drawTile(g, 74, 58, 76, 126, new Color(0x1C, 0x42, 0x84, 215), icTv, "CANAIS", true);
                drawTile(g, 162, 58, 76, 126, new Color(0x26, 0x35, 0x78, 215), icMovie, "FILMES", false);
                drawTile(g, 250, 58, 76, 126, new Color(0x1A, 0x4A, 0x6E, 215), icSeries, "S\u00c9RIES", false);
                break;
            case 5:
                drawTile(g, 42, 62, 72, 114, new Color(0x18, 0x4C, 0x8C, 220), icTv, "CANAIS", true);
                drawTile(g, 124, 62, 72, 114, new Color(0x2A, 0x38, 0x80, 220), icMovie, "FILMES", false);
                drawTile(g, 206, 62, 72, 114, new Color(0x48, 0x28, 0x78, 220), icSeries, "S\u00c9RIES", false);
                drawTile(g, 288, 62, 72, 114, new Color(0x14, 0x52, 0x6A, 220), null, "TEMAS", false);
                break;
            case 6:
                drawArtCard(g, 82, 58, 72, 122, canaisVVV, "CANAIS", new Color(0x1E, 0x78, 0xC8), true);
                drawArtCard(g, 164, 58, 72, 122, filmesVVV, "FILMES", new Color(0xC8, 0x2E, 0x56), false);
                drawArtCard(g, 246, 58, 72, 122, seriesVVV, "S\u00c9RIES", new Color(0x78, 0x38, 0xC8), false);
                break;
            case 7:
                drawTile(g, 62, 48, 56, 140, new Color(0x18, 0x52, 0x9C, 225), icTv, "TV", true);
                drawTile(g, 128, 48, 56, 140, new Color(0x7E, 0x28, 0x82, 225), icMovie, "VOD", false);
                drawTile(g, 194, 48, 56, 140, new Color(0x18, 0x6A, 0x82, 225), icSeries, "S\u00c9RIES", false);
                drawTile(g, 260, 48, 56, 140, new Color(0x2A, 0x3C, 0x6E, 225), null, "TEMAS", false);
                break;
            case 10:
                drawInfoPanel(g, 24, 46, 352, 78, new Color(0x16, 0x3C, 0x7E));
                drawTile(g, 34, 136, 62, 62, new Color(0x1D, 0x56, 0xA8, 230), icTv, "CANAIS", true);
                drawTile(g, 106, 136, 62, 62, new Color(0x88, 0x24, 0x6C, 230), icMovie, "FILMES", false);
                drawTile(g, 178, 136, 62, 62, new Color(0x20, 0x6A, 0x7A, 230), icSeries, "S\u00c9RIES", false);
                drawTile(g, 250, 136, 62, 62, new Color(0x36, 0x3A, 0x78, 230), null, "TEMAS", false);
                drawTile(g, 322, 136, 48, 62, new Color(0x22, 0x2E, 0x4A, 230), null, "AJUST.", false);
                break;
            case 12:
                drawStripBtn(g, 20, 44, 68, 22, "Canais");
                drawStripBtn(g, 94, 44, 68, 22, "Filmes");
                drawStripBtn(g, 168, 44, 68, 22, "S\u00e9ries");
                drawStripBtn(g, 242, 44, 68, 22, "Temas");
                drawStripBtn(g, 316, 44, 64, 22, "Ajustes");
                drawInfoPanel(g, 20, 76, 360, 126, new Color(0x18, 0x42, 0x86));
                break;
            case 13:
                drawTile(g, 24, 78, 110, 56, new Color(0x16, 0x58, 0x9C, 225), icTv, "CANAIS", true);
                drawTile(g, 145, 78, 110, 56, new Color(0x6E, 0x26, 0x86, 225), icMovie, "FILMES", false);
                drawTile(g, 266, 78, 110, 56, new Color(0x18, 0x6E, 0x72, 225), icSeries, "S\u00c9RIES", false);
                drawStripBtn(g, 60, 152, 85, 28, "Temas");
                drawStripBtn(g, 158, 152, 85, 28, "Playlist");
                drawStripBtn(g, 256, 152, 85, 28, "Ajustes");
                break;
            case 14:
                drawArtCard(g, 48, 52, 240, 44, canaisV, "CANAIS", new Color(0x1D, 0x62, 0xA8), true);
                drawArtCard(g, 48, 104, 240, 44, filmesV, "FILMES", new Color(0xA4, 0x26, 0x5E), false);
                drawArtCard(g, 48, 156, 240, 44, seriesV, "S\u00c9RIES", new Color(0x52, 0x2C, 0x98), false);
                drawStripBtn(g, 300, 62, 76, 34, "Temas");
                drawStripBtn(g, 300, 106, 76, 34, "Ajustes");
                drawStripBtn(g, 300, 150, 76, 34, "Sair");
                break;
            case 15:
                drawTile(g, 24, 54, 76, 108, new Color(0x18, 0x56, 0x9E, 220), icTv, "CANAIS", true);
                drawTile(g, 110, 54, 76, 108, new Color(0x7A, 0x26, 0x78, 220), icMovie, "FILMES", false);
                drawTile(g, 196, 54, 76, 108, new Color(0x16, 0x68, 0x84, 220), icSeries, "S\u00c9RIES", false);
                drawInfoPanel(g, 282, 54, 96, 144, new Color(0x28, 0x38, 0x66));
                drawStripBtn(g, 24, 172, 120, 26, "Playlists");
                drawStripBtn(g, 152, 172, 120, 26, "Ajustes");
                break;
            case 16:
                drawArtCard(g, 28, 52, 108, 134, canaisV3, "CANAIS", new Color(0x16, 0x68, 0xB8), true);
                drawArtCard(g, 146, 52, 108, 134, filmesV3, "FILMES", new Color(0xB8, 0x28, 0x52), false);
                drawArtCard(g, 264, 52, 108, 134, seriesV3, "S\u00c9RIES", new Color(0x20, 0x7A, 0x68), false);
                break;
            case 17:
            case 22:
                g.setColor(new Color(12, 18, 36, 232));
                g.fillRect(0, 0, 108, h);
                g.setColor(new Color(255, 255, 255, 40));
                g.drawLine(108, 0, 108, h);
                if (logo != null) g.drawImage(logo, 18, 12, 68, 28, null);
                drawStripBtn(g, 12, 54, 84, 24, "Canais");
                drawStripBtn(g, 12, 84, 84, 24, "Filmes");
                drawStripBtn(g, 12, 114, 84, 24, "S\u00e9ries");
                drawStripBtn(g, 12, 144, 84, 24, "Temas");
                drawStripBtn(g, 12, 174, 84, 24, "Ajustes");
                drawInfoPanel(g, 124, 26, 256, 174, t == 17 ? new Color(0x1C, 0x4E, 0x9C) : new Color(0x5E, 0x20, 0x7A));
                break;
            case 19:
                drawArtCard(g, 24, 64, 80, 82, catTv, "CANAIS", new Color(0x1A, 0x68, 0xB8), true);
                drawArtCard(g, 114, 64, 80, 82, catVod, "FILMES", new Color(0xC2, 0x26, 0x5A), false);
                drawArtCard(g, 204, 64, 80, 82, catSer, "S\u00c9RIES", new Color(0x64, 0x2C, 0xB2), false);
                drawArtCard(g, 294, 64, 80, 82, catEpg, "TEMAS", new Color(0x12, 0x7A, 0x86), false);
                drawStripBtn(g, 60, 166, 130, 24, "Mudar Playlist");
                drawStripBtn(g, 206, 166, 130, 24, "Configura\u00e7\u00f5es");
                break;
            case 23:
                drawArtCard(g, 22, 48, 76, 68, catTv, "CANAIS", new Color(0x18, 0x64, 0xB4), true);
                drawArtCard(g, 302, 48, 76, 68, catVod, "FILMES", new Color(0xB8, 0x26, 0x5C), false);
                drawArtCard(g, 22, 124, 76, 68, catEpg, "TEMAS", new Color(0x14, 0x78, 0x7A), false);
                drawArtCard(g, 302, 124, 76, 68, catSer, "S\u00c9RIES", new Color(0x62, 0x2A, 0xB0), false);
                drawInfoPanel(g, 108, 54, 184, 130, new Color(0x1D, 0x35, 0x68));
                break;
        }

        g.setColor(new Color(0, 0, 0, 140));
        g.fillRoundRect(w - 54, h - 22, 46, 16, 6, 6);
        g.setColor(new Color(220, 230, 255));
        g.setFont(new Font("SansSerif", Font.BOLD, 9));
        g.drawString("T" + t, w - 40, h - 10);

        g.dispose();
        return img;
    }

    private static void drawTile(Graphics2D g, int x, int y, int w, int h, Color bg, BufferedImage icon, String label, boolean focused) {
        g.setColor(bg);
        g.fillRoundRect(x, y, w, h, 10, 10);
        g.setColor(focused ? Color.WHITE : new Color(255, 255, 255, 75));
        g.setStroke(new BasicStroke(focused ? 2.0f : 1.0f));
        g.drawRoundRect(x, y, w, h, 10, 10);
        if (icon != null) {
            int sz = Math.max(18, Math.min(Math.min(w, h) / 2, 34));
            g.drawImage(icon, x + (w - sz) / 2, y + (h - sz) / 2 - 7, sz, sz, null);
        }
        g.setColor(Color.WHITE);
        g.setFont(new Font("SansSerif", Font.BOLD, Math.min(10, Math.max(7, w / 8))));
        FontMetrics fm = g.getFontMetrics();
        g.drawString(label, x + (w - fm.stringWidth(label)) / 2, y + h - 8);
    }

    private static void drawArtCard(Graphics2D g, int x, int y, int w, int h, BufferedImage art, String label, Color fallback, boolean focused) {
        Shape old = g.getClip();
        g.setClip(new RoundRectangle2D.Float(x, y, w, h, 10, 10));
        if (art != null) g.drawImage(art, x, y, w, h, null);
        else { g.setColor(fallback); g.fillRect(x, y, w, h); }
        g.setClip(old);
        g.setColor(focused ? Color.WHITE : new Color(255, 255, 255, 85));
        g.setStroke(new BasicStroke(focused ? 2.2f : 1.0f));
        g.drawRoundRect(x, y, w, h, 10, 10);
    }

    private static void drawStripBtn(Graphics2D g, int x, int y, int w, int h, String txt) {
        g.setColor(new Color(22, 46, 94, 215));
        g.fillRoundRect(x, y, w, h, 7, 7);
        g.setColor(new Color(145, 190, 255, 100));
        g.setStroke(new BasicStroke(1f));
        g.drawRoundRect(x, y, w, h, 7, 7);
        g.setColor(Color.WHITE);
        g.setFont(new Font("SansSerif", Font.BOLD, 8));
        FontMetrics fm = g.getFontMetrics();
        g.drawString(txt, x + (w - fm.stringWidth(txt)) / 2, y + (h + fm.getAscent()) / 2 - 1);
    }

    private static void drawInfoPanel(Graphics2D g, int x, int y, int w, int h, Color tint) {
        g.setPaint(new LinearGradientPaint(x, y, x + w, y + h,
                new float[]{0f, 1f},
                new Color[]{new Color(tint.getRed(), tint.getGreen(), tint.getBlue(), 165),
                        new Color(12, 18, 36, 200)}));
        g.fillRoundRect(x, y, w, h, 10, 10);
        g.setColor(new Color(255, 255, 255, 55));
        g.setStroke(new BasicStroke(1f));
        g.drawRoundRect(x, y, w, h, 10, 10);
    }

    private static BufferedImage loadDrawable(String name) {
        try {
            File f = new File(DRAWABLE_DIR, name);
            if (f.exists()) return ImageIO.read(f);
        } catch (Exception ignored) {}
        return null;
    }

    private static void setupHQ(Graphics2D g) {
        g.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);
        g.setRenderingHint(RenderingHints.KEY_INTERPOLATION, RenderingHints.VALUE_INTERPOLATION_BICUBIC);
        g.setRenderingHint(RenderingHints.KEY_RENDERING, RenderingHints.VALUE_RENDER_QUALITY);
        g.setRenderingHint(RenderingHints.KEY_TEXT_ANTIALIASING, RenderingHints.VALUE_TEXT_ANTIALIAS_ON);
    }

    private static void savePng(BufferedImage img, File out) throws Exception {
        ImageIO.write(img, "png", out);
    }

    private static void saveJpg(BufferedImage img, File out, float quality) throws Exception {
        BufferedImage rgb = new BufferedImage(img.getWidth(), img.getHeight(), BufferedImage.TYPE_INT_RGB);
        Graphics2D g = rgb.createGraphics();
        g.drawImage(img, 0, 0, null);
        g.dispose();
        Iterator<ImageWriter> writers = ImageIO.getImageWritersByFormatName("jpg");
        ImageWriter writer = writers.next();
        try (ImageOutputStream ios = ImageIO.createImageOutputStream(out)) {
            writer.setOutput(ios);
            ImageWriteParam param = writer.getDefaultWriteParam();
            param.setCompressionMode(ImageWriteParam.MODE_EXPLICIT);
            param.setCompressionQuality(quality);
            writer.write(null, new IIOImage(rgb, null, null), param);
        } finally {
            writer.dispose();
        }
    }
}

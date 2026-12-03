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
            "C:\\Users\\Mark\\.gemini\\antigravity\\brain\\89e78021-abfd-409f-ac61-8a40d2edf94f\\scratch\\themes_contact_sheet.jpg");

    public static void main(String[] args) throws Exception {
        NODPI_DIR.mkdirs();
        PREVIEW_DIR.mkdirs();
        CONTACT_SHEET.getParentFile().mkdirs();

        // 1. Generate Theme 24 Background (1280x720)
        BufferedImage t24Bg = renderTheme24Background(1280, 720);
        saveJpg(t24Bg, new File(NODPI_DIR, "t24_bg.jpg"), 0.92f);

        // 2. Generate Theme 24 4 Neon Cards (normal & focused) 440x440
        // Card 1 (Live TV): crimson-magenta bottom-left -> violet center -> vivid cyan-teal top-right
        BufferedImage c1N = renderNeonCard(440, 440,
                new Color(0x9E, 0x16, 0x42), new Color(0x52, 0x26, 0x8C), new Color(0x00, 0xD2, 0xC6),
                new Color(0xE8, 0x1C, 0x52), false, new Color(0xFF, 0x4D, 0x7A));
        BufferedImage c1F = renderNeonCard(440, 440,
                new Color(0xB8, 0x18, 0x4A), new Color(0x5E, 0x2A, 0x9C), new Color(0x00, 0xE6, 0xD8),
                new Color(0xFF, 0x2A, 0x64), true, new Color(0xFF, 0x52, 0x82));
        savePng(c1N, new File(NODPI_DIR, "t24_card_live_normal.png"));
        savePng(c1F, new File(NODPI_DIR, "t24_card_live_focus.png"));

        // Card 2 (Movies): warm amber-orange top-left -> vivid hot magenta-pink top-right/center -> cobalt blue bottom-right
        BufferedImage c2N = renderNeonCard(440, 440,
                new Color(0xF2, 0x6A, 0x24), new Color(0xE8, 0x20, 0x76), new Color(0xF0, 0x28, 0x8E),
                new Color(0x28, 0x42, 0xB8), false, new Color(0xFF, 0x62, 0x7E));
        BufferedImage c2F = renderNeonCard(440, 440,
                new Color(0xFF, 0x7A, 0x30), new Color(0xFA, 0x28, 0x84), new Color(0xFF, 0x3A, 0x9E),
                new Color(0x36, 0x52, 0xD2), true, new Color(0xFF, 0x72, 0x8C));
        savePng(c2N, new File(NODPI_DIR, "t24_card_movie_normal.png"));
        savePng(c2F, new File(NODPI_DIR, "t24_card_movie_focus.png"));

        // Card 3 (Series): bright orchid-purple left -> deep violet bottom-left -> electric sky-cyan top-right
        BufferedImage c3N = renderNeonCard(440, 440,
                new Color(0xA4, 0x26, 0xEE), new Color(0x5E, 0x24, 0xB8), new Color(0x36, 0xB4, 0xFA),
                new Color(0x7C, 0x2E, 0xF0), false, new Color(0xB4, 0x5C, 0xFF));
        BufferedImage c3F = renderNeonCard(440, 440,
                new Color(0xB8, 0x32, 0xFF), new Color(0x6C, 0x2E, 0xCC), new Color(0x48, 0xC6, 0xFF),
                new Color(0x8C, 0x3E, 0xFF), true, new Color(0xC2, 0x72, 0xFF));
        savePng(c3N, new File(NODPI_DIR, "t24_card_series_normal.png"));
        savePng(c3F, new File(NODPI_DIR, "t24_card_series_focus.png"));

        // Card 4 (Themes): vivid coral-rose top-left -> luminous cyan-teal top-right -> deep midnight blue bottom
        BufferedImage c4N = renderNeonCard(440, 440,
                new Color(0xEA, 0x46, 0x72), new Color(0x28, 0x7A, 0xB8), new Color(0x00, 0xD2, 0xDA),
                new Color(0x16, 0x32, 0x6E), false, new Color(0x38, 0xE2, 0xEB));
        BufferedImage c4F = renderNeonCard(440, 440,
                new Color(0xFF, 0x56, 0x84), new Color(0x32, 0x8E, 0xCC), new Color(0x14, 0xE8, 0xEE),
                new Color(0x1E, 0x42, 0x86), true, new Color(0x58, 0xF0, 0xF8));
        savePng(c4N, new File(NODPI_DIR, "t24_card_themes_normal.png"));
        savePng(c4F, new File(NODPI_DIR, "t24_card_themes_focus.png"));

        System.out.println("Generated Theme 24 high-res drawables in drawable-nodpi.");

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
            if (t == 24) {
                img = renderTheme24Preview(400, 225, t24Bg, c1F, c2N, c3N, c4N);
            } else {
                img = renderLegacyThemePreview(t, 400, 225, bg1, logo,
                        canaisV, filmesV, seriesV,
                        canaisVVV, filmesVVV, seriesVVV,
                        canaisVVVV, filmesVVVV, seriesVVVV,
                        canaisV3, filmesV3, seriesV3,
                        catTv, catVod, catSer, catEpg,
                        icTv, icMovie, icSeries);
            }
            previews[t - 1] = img;
            saveJpg(img, new File(PREVIEW_DIR, "theme_" + t + ".jpg"), 0.86f);
        }
        System.out.println("Generated all 26 theme preview thumbnails in assets/theme_previews/.");

        // 4. Render a contact sheet for visual verification (5 cols x 6 rows)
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
            sg.drawImage(previews[i], x, y, cellW, 157, null);
            sg.setColor(i == 23 ? new Color(0xFF, 0x2D, 0x55) : new Color(0x30, 0x3D, 0x58));
            sg.setStroke(new BasicStroke(i == 23 ? 3f : 1.5f));
            sg.drawRect(x, y, cellW, 157);
            sg.setColor(Color.WHITE);
            sg.setFont(new Font("SansSerif", Font.BOLD, 13));
            sg.drawString(i == 23 ? "Tema 24 — Neon Glow (NOVO)" : ("Tema " + (i + 1)), x + 4, y + 174);
        }
        sg.dispose();
        saveJpg(sheet, CONTACT_SHEET, 0.90f);
        System.out.println("Saved verification contact sheet: " + CONTACT_SHEET.getAbsolutePath());
    }

    private static BufferedImage renderTheme24Background(int w, int h) {
        BufferedImage img = new BufferedImage(w, h, BufferedImage.TYPE_INT_RGB);
        Graphics2D g = img.createGraphics();
        setupHQ(g);

        // Deep dark obsidian-navy base gradient
        g.setPaint(new LinearGradientPaint(0, 0, w, h,
                new float[]{0f, 0.5f, 1f},
                new Color[]{new Color(0x06, 0x08, 0x10), new Color(0x0A, 0x0E, 0x1B), new Color(0x05, 0x09, 0x14)}));
        g.fillRect(0, 0, w, h);

        // Left crimson-rose ambient aura (like photo)
        g.setPaint(new RadialGradientPaint(new Point2D.Float(w * 0.08f, h * 0.42f), w * 0.50f,
                new float[]{0f, 0.45f, 1f},
                new Color[]{new Color(220, 22, 68, 92), new Color(150, 18, 80, 38), new Color(10, 14, 27, 0)}));
        g.fillRect(0, 0, w, h);

        // Right cyan-teal ambient aura (like photo)
        g.setPaint(new RadialGradientPaint(new Point2D.Float(w * 0.92f, h * 0.52f), w * 0.50f,
                new float[]{0f, 0.45f, 1f},
                new Color[]{new Color(0, 198, 228, 78), new Color(20, 96, 178, 32), new Color(10, 14, 27, 0)}));
        g.fillRect(0, 0, w, h);

        // Subtle center violet ambience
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

        // Soft outer neon glow when focused
        if (focused) {
            for (int i = 14; i >= 2; i -= 2) {
                int alpha = Math.max(8, (16 - i) * 14);
                g.setColor(new Color(glowColor.getRed(), glowColor.getGreen(), glowColor.getBlue(), Math.min(180, alpha)));
                g.setStroke(new BasicStroke(i * 1.3f, BasicStroke.CAP_ROUND, BasicStroke.JOIN_ROUND));
                g.draw(new RoundRectangle2D.Float(inset, inset, cw, ch, rad, rad));
            }
        } else {
            // Subtle drop shadow
            g.setColor(new Color(0, 0, 0, 75));
            g.fill(new RoundRectangle2D.Float(inset, inset + 4, cw, ch, rad, rad));
        }

        // Clip to rounded rectangle for lush multi-layer mesh gradient
        Shape clip = new RoundRectangle2D.Float(inset, inset, cw, ch, rad, rad);
        Shape oldClip = g.getClip();
        g.setClip(clip);

        // Layer 1: Diagonal base gradient (top-left -> mid -> bottom-right)
        g.setPaint(new LinearGradientPaint(inset, inset, inset + cw, inset + ch,
                new float[]{0f, 0.52f, 1f},
                new Color[]{cTopLeft, cMid, cBottom}));
        g.fillRect(inset, inset, cw, ch);

        // Layer 2: Luminous radial bloom from top-right corner
        g.setPaint(new RadialGradientPaint(new Point2D.Float(inset + cw * 0.90f, inset + ch * 0.14f), cw * 0.92f,
                new float[]{0f, 0.55f, 1f},
                new Color[]{
                        new Color(cTopRight.getRed(), cTopRight.getGreen(), cTopRight.getBlue(), 245),
                        new Color(cTopRight.getRed(), cTopRight.getGreen(), cTopRight.getBlue(), 110),
                        new Color(cTopRight.getRed(), cTopRight.getGreen(), cTopRight.getBlue(), 0)
                }));
        g.fillRect(inset, inset, cw, ch);

        // Layer 3: Luminous radial bloom from bottom-left
        g.setPaint(new RadialGradientPaint(new Point2D.Float(inset + cw * 0.12f, inset + ch * 0.88f), cw * 0.78f,
                new float[]{0f, 0.6f, 1f},
                new Color[]{
                        new Color(cTopLeft.getRed(), cTopLeft.getGreen(), cTopLeft.getBlue(), 195),
                        new Color(cBottom.getRed(), cBottom.getGreen(), cBottom.getBlue(), 80),
                        new Color(cBottom.getRed(), cBottom.getGreen(), cBottom.getBlue(), 0)
                }));
        g.fillRect(inset, inset, cw, ch);

        // Layer 4: Subtle dark bottom scrim for super crisp white label legibility
        g.setPaint(new LinearGradientPaint(0, inset + ch * 0.55f, 0, inset + ch,
                new float[]{0f, 1f},
                new Color[]{new Color(0, 0, 0, 0), new Color(6, 8, 18, 105)}));
        g.fillRect(inset, inset, cw, ch);

        // Layer 5: Subtle top glass specular sheen
        g.setPaint(new LinearGradientPaint(0, inset, 0, inset + ch * 0.35f,
                new float[]{0f, 1f},
                new Color[]{new Color(255, 255, 255, focused ? 52 : 34), new Color(255, 255, 255, 0)}));
        g.fillRect(inset, inset, cw, ch);

        g.setClip(oldClip);

        // Crisp neon/glass border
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

        // Top-left glowing red play triangle + "IBO Player Pro"
        drawNeonPlayLogo(g, 20, 16, 18);
        g.setColor(Color.WHITE);
        g.setFont(new Font("SansSerif", Font.BOLD, 14));
        g.drawString("IBO Player Pro", 44, 30);

        // Top-right Date + Clock
        g.setFont(new Font("SansSerif", Font.PLAIN, 9));
        g.setColor(new Color(0xA8, 0xB3, 0xCF));
        g.drawString("DEZ 03", w - 82, 29);
        g.setFont(new Font("SansSerif", Font.BOLD, 13));
        g.setColor(Color.WHITE);
        g.drawString("19:45", w - 48, 30);

        // 4 glowing gradient cards
        BufferedImage[] cards = {c1, c2, c3, c4};
        String[] labels = {"Canais", "Filmes", "S\u00e9ries", "Temas"};
        int cardSize = 84;
        int gap = 10;
        int totalW = cardSize * 4 + gap * 3;
        int startX = (w - totalW) / 2;
        int cardY = 58;

        for (int i = 0; i < 4; i++) {
            int cx = startX + i * (cardSize + gap);
            int extra = (i == 0) ? 4 : 0;
            g.drawImage(cards[i], cx - extra / 2, cardY - extra / 2, cardSize + extra, cardSize + extra, null);

            // Crisp vector icon inside card
            g.setColor(Color.WHITE);
            g.setStroke(new BasicStroke(2.0f, BasicStroke.CAP_ROUND, BasicStroke.JOIN_ROUND));
            int ix = cx + cardSize / 2;
            int iy = cardY + cardSize / 2 - 8;
            if (i == 0) { // TV
                g.drawRoundRect(ix - 12, iy - 7, 24, 16, 4, 4);
                g.drawLine(ix - 5, iy - 13, ix, iy - 7);
                g.drawLine(ix + 5, iy - 13, ix, iy - 7);
            } else if (i == 1) { // Play circle
                g.drawOval(ix - 11, iy - 11, 22, 22);
                Polygon tri = new Polygon(new int[]{ix - 3, ix - 3, ix + 6}, new int[]{iy - 5, iy + 5, iy}, 3);
                g.fillPolygon(tri);
            } else if (i == 2) { // Clapperboard
                g.drawRoundRect(ix - 11, iy - 8, 22, 17, 3, 3);
                g.drawLine(ix - 11, iy - 2, ix + 11, iy - 2);
                g.drawLine(ix - 6, iy - 8, ix - 2, iy - 2);
                g.drawLine(ix + 2, iy - 8, ix + 6, iy - 2);
            } else { // Palette
                g.drawOval(ix - 11, iy - 10, 22, 20);
                g.fillOval(ix - 5, iy - 4, 3, 3);
                g.fillOval(ix + 1, iy - 5, 3, 3);
                g.fillOval(ix + 4, iy + 1, 3, 3);
            }

            // Label
            g.setFont(new Font("SansSerif", Font.BOLD, 10));
            FontMetrics fm = g.getFontMetrics();
            int tw = fm.stringWidth(labels[i]);
            g.drawString(labels[i], cx + (cardSize - tw) / 2, cardY + cardSize - 14);
        }

        // Bottom-left frosted pills
        drawGlassPill(g, 20, h - 38, 72, 22, "Recarregar");
        drawGlassPill(g, 98, h - 38, 46, 22, "Sair");

        // Bottom-right 3 frosted icon buttons (Search, Playlist, Settings)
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
        if (kind == 0) { // Search
            g.drawOval(cx - 5, cy - 5, 8, 8);
            g.drawLine(cx + 2, cy + 2, cx + 6, cy + 6);
        } else if (kind == 1) { // TV/Playlist
            g.drawRoundRect(cx - 6, cy - 4, 12, 8, 2, 2);
            g.drawLine(cx - 3, cy + 6, cx + 3, cy + 6);
        } else { // Gear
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

        // Background: actual background1.jpg with subtle dark overlay
        if (bg1 != null) {
            g.drawImage(bg1, 0, 0, w, h, null);
        } else {
            g.setColor(new Color(0x0B, 0x15, 0x30));
            g.fillRect(0, 0, w, h);
        }
        // Dark gradient scrim for themes using bg_gradient_2
        if (t == 2 || t == 6 || t == 7 || t == 8 || t == 9 || t == 13 || t == 14 || t == 15 || t == 16 || t == 19 || t == 21 || t == 23) {
            g.setPaint(new LinearGradientPaint(0, h, 0, 0,
                    new float[]{0f, 0.7f, 1f},
                    new Color[]{new Color(0, 0, 0, 190), new Color(0, 0, 0, 75), new Color(0, 0, 0, 20)}));
            g.fillRect(0, 0, w, h);
        } else {
            g.setColor(new Color(4, 10, 24, 85));
            g.fillRect(0, 0, w, h);
        }

        // Helper logo placement
        if (logo != null) {
            if (t == 1) {
                g.drawImage(logo, (w - 64) / 2, 16, 64, 28, null);
            } else if (t == 10 || t == 11 || t == 17 || t == 18 || t == 22 || t == 25 || t == 26) {
                g.drawImage(logo, 14, 12, 54, 24, null);
            } else {
                g.drawImage(logo, 16, 12, 56, 25, null);
            }
        }

        // Draw top-right utility dots for themes with top utility strip
        if (t != 1 && t != 17 && t != 22 && t != 25 && t != 26) {
            for (int u = 0; u < 4; u++) {
                g.setColor(new Color(20, 42, 85, 200));
                g.fillRoundRect(w - 16 - (4 - u) * 20, 14, 16, 16, 4, 4);
                g.setColor(new Color(140, 180, 255, 110));
                g.drawRoundRect(w - 16 - (4 - u) * 20, 14, 16, 16, 4, 4);
            }
        }

        // Render authentic layout geometry per theme
        switch (t) {
            case 1: // Classic IBO: Big Live left + 2x2 middle + 3 stacked buttons right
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
            case 9: // 3 Tall Colorful Poster Cards (canaisvvvv, filmesvvvv, seriesvvvv) — exact match to user's earlier screenshot!
                drawArtCard(g, 92, 66, 66, 114, canaisVVVV, "CANAIS", new Color(0xD4, 0xA2, 0x18), t == 9);
                drawArtCard(g, 167, 66, 66, 114, filmesVVVV, "FILMES", new Color(0xB8, 0x24, 0xB8), false);
                drawArtCard(g, 242, 66, 66, 114, seriesVVVV, "S\u00c9RIES", new Color(0x28, 0x7A, 0xB8), false);
                break;

            case 3:
            case 11: // Vertical stack left menu + showcase right
                drawStripBtn(g, 22, 60, 128, 28, "Canais ao Vivo");
                drawStripBtn(g, 22, 96, 128, 28, "Filmes");
                drawStripBtn(g, 22, 132, 128, 28, "S\u00e9ries");
                drawStripBtn(g, 22, 168, 128, 24, "Temas & Ajustes");
                drawInfoPanel(g, 166, 60, 210, 132, t == 3 ? new Color(0x1B, 0x4E, 0x9C) : new Color(0x4E, 0x22, 0x8A));
                break;

            case 4: // 3 Tall Glass Cards centered
                drawTile(g, 74, 58, 76, 126, new Color(0x1C, 0x42, 0x84, 215), icTv, "CANAIS", true);
                drawTile(g, 162, 58, 76, 126, new Color(0x26, 0x35, 0x78, 215), icMovie, "FILMES", false);
                drawTile(g, 250, 58, 76, 126, new Color(0x1A, 0x4A, 0x6E, 215), icSeries, "S\u00c9RIES", false);
                break;

            case 5: // 4 Medium Vertical Cards centered
                drawTile(g, 42, 62, 72, 114, new Color(0x18, 0x4C, 0x8C, 220), icTv, "CANAIS", true);
                drawTile(g, 124, 62, 72, 114, new Color(0x2A, 0x38, 0x80, 220), icMovie, "FILMES", false);
                drawTile(g, 206, 62, 72, 114, new Color(0x48, 0x28, 0x78, 220), icSeries, "S\u00c9RIES", false);
                drawTile(g, 288, 62, 72, 114, new Color(0x14, 0x52, 0x6A, 220), null, "TEMAS", false);
                break;

            case 6: // 3 Art Cards (canaisvvv)
                drawArtCard(g, 82, 58, 72, 122, canaisVVV, "CANAIS", new Color(0x1E, 0x78, 0xC8), true);
                drawArtCard(g, 164, 58, 72, 122, filmesVVV, "FILMES", new Color(0xC8, 0x2E, 0x56), false);
                drawArtCard(g, 246, 58, 72, 122, seriesVVV, "S\u00c9RIES", new Color(0x78, 0x38, 0xC8), false);
                break;

            case 7:
            case 8: // Tall slim vertical pillars (80x200)
                drawTile(g, 62, 48, 56, 140, new Color(0x18, 0x52, 0x9C, 225), icTv, "TV", true);
                drawTile(g, 128, 48, 56, 140, new Color(0x7E, 0x28, 0x82, 225), icMovie, "VOD", false);
                drawTile(g, 194, 48, 56, 140, new Color(0x18, 0x6A, 0x82, 225), icSeries, "S\u00c9RIES", false);
                drawTile(g, 260, 48, 56, 140, new Color(0x2A, 0x3C, 0x6E, 225), null, "TEMAS", false);
                if (t == 8) {
                    drawStripBtn(g, 324, 62, 56, 28, "Ajustes");
                    drawStripBtn(g, 324, 100, 56, 28, "Lista");
                    drawStripBtn(g, 324, 138, 56, 28, "Sair");
                }
                break;

            case 10:
            case 18: // Square icon dock bottom/center
                drawInfoPanel(g, 24, 46, 352, 78, t == 10 ? new Color(0x16, 0x3C, 0x7E) : new Color(0x46, 0x1E, 0x6E));
                drawTile(g, 34, 136, 62, 62, new Color(0x1D, 0x56, 0xA8, 230), icTv, "CANAIS", true);
                drawTile(g, 106, 136, 62, 62, new Color(0x88, 0x24, 0x6C, 230), icMovie, "FILMES", false);
                drawTile(g, 178, 136, 62, 62, new Color(0x20, 0x6A, 0x7A, 230), icSeries, "S\u00c9RIES", false);
                drawTile(g, 250, 136, 62, 62, new Color(0x36, 0x3A, 0x78, 230), null, "TEMAS", false);
                drawTile(g, 322, 136, 48, 62, new Color(0x22, 0x2E, 0x4A, 230), null, "AJUST.", false);
                break;

            case 12: // Top horizontal nav bar + hero stage
                drawStripBtn(g, 20, 44, 68, 22, "Canais");
                drawStripBtn(g, 94, 44, 68, 22, "Filmes");
                drawStripBtn(g, 168, 44, 68, 22, "S\u00e9ries");
                drawStripBtn(g, 242, 44, 68, 22, "Temas");
                drawStripBtn(g, 316, 44, 64, 22, "Ajustes");
                drawInfoPanel(g, 20, 76, 360, 126, new Color(0x18, 0x42, 0x86));
                break;

            case 13: // Wide rectangular buttons row
                drawTile(g, 24, 78, 110, 56, new Color(0x16, 0x58, 0x9C, 225), icTv, "CANAIS", true);
                drawTile(g, 145, 78, 110, 56, new Color(0x6E, 0x26, 0x86, 225), icMovie, "FILMES", false);
                drawTile(g, 266, 78, 110, 56, new Color(0x18, 0x6E, 0x72, 225), icSeries, "S\u00c9RIES", false);
                drawStripBtn(g, 60, 152, 85, 28, "Temas");
                drawStripBtn(g, 158, 152, 85, 28, "Playlist");
                drawStripBtn(g, 256, 152, 85, 28, "Ajustes");
                break;

            case 14: // 3 Wide horizontal banner bars (canaisv, filmesv, seriesv)
                drawArtCard(g, 48, 52, 240, 44, canaisV, "CANAIS", new Color(0x1D, 0x62, 0xA8), true);
                drawArtCard(g, 48, 104, 240, 44, filmesV, "FILMES", new Color(0xA4, 0x26, 0x5E), false);
                drawArtCard(g, 48, 156, 240, 44, seriesV, "S\u00c9RIES", new Color(0x52, 0x2C, 0x98), false);
                drawStripBtn(g, 300, 62, 76, 34, "Temas");
                drawStripBtn(g, 300, 106, 76, 34, "Ajustes");
                drawStripBtn(g, 300, 150, 76, 34, "Sair");
                break;

            case 15: // Asymmetric cards + vertical sidebar
                drawTile(g, 24, 54, 76, 108, new Color(0x18, 0x56, 0x9E, 220), icTv, "CANAIS", true);
                drawTile(g, 110, 54, 76, 108, new Color(0x7A, 0x26, 0x78, 220), icMovie, "FILMES", false);
                drawTile(g, 196, 54, 76, 108, new Color(0x16, 0x68, 0x84, 220), icSeries, "S\u00c9RIES", false);
                drawInfoPanel(g, 282, 54, 96, 144, new Color(0x28, 0x38, 0x66));
                drawStripBtn(g, 24, 172, 120, 26, "Playlists");
                drawStripBtn(g, 152, 172, 120, 26, "Ajustes");
                break;

            case 16: // 3 Extra-Wide Full Poster Banners (canaisvtres, filmesvtres, seriesvtres)
                drawArtCard(g, 28, 52, 108, 134, canaisV3, "CANAIS", new Color(0x16, 0x68, 0xB8), true);
                drawArtCard(g, 146, 52, 108, 134, filmesV3, "FILMES", new Color(0xB8, 0x28, 0x52), false);
                drawArtCard(g, 264, 52, 108, 134, seriesV3, "S\u00c9RIES", new Color(0x20, 0x7A, 0x68), false);
                break;

            case 17:
            case 22: // Left Navigation Drawer Sidebar (menu=True)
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
            case 20:
            case 21: // 4 Square Illustrated Cards (cat_tv, cat_vod, cat_series, cat_epg)
                int yOff = (t == 20) ? 62 : 70;
                drawArtCard(g, 24, yOff, 80, 82, catTv, "CANAIS", new Color(0x1A, 0x68, 0xB8), true);
                drawArtCard(g, 114, yOff, 80, 82, catVod, "FILMES", new Color(0xC2, 0x26, 0x5A), false);
                drawArtCard(g, 204, yOff, 80, 82, catSer, "S\u00c9RIES", new Color(0x64, 0x2C, 0xB2), false);
                drawArtCard(g, 294, yOff, 80, 82, catEpg, "TEMAS", new Color(0x12, 0x7A, 0x86), false);
                if (t == 19) {
                    drawStripBtn(g, 60, 168, 130, 24, "Mudar Playlist");
                    drawStripBtn(g, 206, 168, 130, 24, "Configura\u00e7\u00f5es");
                }
                break;

            case 23: // 4 Corner Square Cards around center stage (cat_tv/vod/series/epg)
                drawArtCard(g, 22, 48, 76, 68, catTv, "CANAIS", new Color(0x18, 0x64, 0xB4), true);
                drawArtCard(g, 302, 48, 76, 68, catVod, "FILMES", new Color(0xB8, 0x26, 0x5C), false);
                drawArtCard(g, 22, 124, 76, 68, catEpg, "TEMAS", new Color(0x14, 0x78, 0x7A), false);
                drawArtCard(g, 302, 124, 76, 68, catSer, "S\u00c9RIES", new Color(0x62, 0x2A, 0xB0), false);
                drawInfoPanel(g, 108, 54, 184, 130, new Color(0x1D, 0x35, 0x68));
                break;

            case 25:
            case 26: // Top compact horizontal bar + large media dashboard
                drawStripBtn(g, 82, 18, 54, 22, "Canais");
                drawStripBtn(g, 142, 18, 54, 22, "Filmes");
                drawStripBtn(g, 202, 18, 54, 22, "S\u00e9ries");
                drawStripBtn(g, 262, 18, 54, 22, "Temas");
                drawStripBtn(g, 322, 18, 58, 22, "Ajustes");
                drawInfoPanel(g, 20, 56, 224, 144, t == 25 ? new Color(0x16, 0x4A, 0x8A) : new Color(0x5A, 0x22, 0x78));
                drawInfoPanel(g, 254, 56, 126, 68, new Color(0x1B, 0x5C, 0x78));
                drawInfoPanel(g, 254, 132, 126, 68, new Color(0x3C, 0x2B, 0x70));
                break;
        }

        // Bottom-right subtle theme number tag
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
            int sz = Math.min(w, h) / 2;
            sz = Math.max(18, Math.min(sz, 34));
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
        if (art != null) {
            g.drawImage(art, x, y, w, h, null);
        } else {
            g.setColor(fallback);
            g.fillRect(x, y, w, h);
        }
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
        } catch (Exception ignored) {
        }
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

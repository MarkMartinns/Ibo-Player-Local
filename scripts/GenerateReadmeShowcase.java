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

public class GenerateReadmeShowcase {
    private static final String ROOT = "C:\\Users\\Mark\\.gemini\\antigravity\\scratch\\ibo-26-temas";

    public static void main(String[] args) throws Exception {
        int W = 1280, H = 520;
        BufferedImage img = new BufferedImage(W, H, BufferedImage.TYPE_INT_RGB);
        Graphics2D g = img.createGraphics();
        g.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);
        g.setRenderingHint(RenderingHints.KEY_INTERPOLATION, RenderingHints.VALUE_INTERPOLATION_BICUBIC);
        g.setRenderingHint(RenderingHints.KEY_RENDERING, RenderingHints.VALUE_RENDER_QUALITY);
        g.setRenderingHint(RenderingHints.KEY_TEXT_ANTIALIASING, RenderingHints.VALUE_TEXT_ANTIALIAS_ON);

        // Background
        g.setPaint(new LinearGradientPaint(0, 0, W, H,
                new float[]{0f, 0.5f, 1f},
                new Color[]{new Color(0x07, 0x0A, 0x14), new Color(0x0B, 0x11, 0x22), new Color(0x06, 0x0B, 0x16)}));
        g.fillRect(0, 0, W, H);

        // Ambient glows
        g.setPaint(new RadialGradientPaint(new Point2D.Float(220, 260), 420,
                new float[]{0f, 1f}, new Color[]{new Color(255, 36, 84, 65), new Color(0, 0, 0, 0)}));
        g.fillRect(0, 0, W, H);
        g.setPaint(new RadialGradientPaint(new Point2D.Float(1060, 260), 420,
                new float[]{0f, 1f}, new Color[]{new Color(0, 212, 218, 55), new Color(0, 0, 0, 0)}));
        g.fillRect(0, 0, W, H);

        // Outer border
        g.setColor(new Color(45, 62, 96));
        g.setStroke(new BasicStroke(2f));
        g.drawRoundRect(2, 2, W - 5, H - 5, 28, 28);

        // LEFT PANEL: Theme 24 Neon Glow Live Preview
        int lx = 34, ly = 72, lw = 610, lh = 343;
        drawBadge(g, lx, 28, 224, 28, new Color(0xFF, 0x2A, 0x55), "★ TEMA 24 — NEON GLOW");
        g.setColor(new Color(0x94, 0xA3, 0xB8));
        g.setFont(new Font("SansSerif", Font.BOLD, 13));
        g.drawString("Tela inicial responsiva (Celular & TV)", lx + 236, 47);

        BufferedImage t24 = ImageIO.read(new File(ROOT, "apk\\assets\\theme_previews\\theme_24.jpg"));
        drawRoundedImage(g, t24, lx, ly, lw, lh, 18);
        g.setColor(new Color(255, 42, 85, 190));
        g.setStroke(new BasicStroke(2.5f));
        g.drawRoundRect(lx, ly, lw, lh, 18, 18);

        // Caption below left panel
        g.setColor(new Color(0xCB, 0xD5, 0xE1));
        g.setFont(new Font("SansSerif", Font.PLAIN, 13));
        g.drawString("4 cartões luminosos em degradê · Relógio ao vivo · Busca global · Foco neon no controle", lx + 4, ly + lh + 28);

        // RIGHT PANEL: Visual Theme Gallery Modal (6 real theme photos)
        int rx = 674, ry = 72, rw = 572, rh = 343;
        drawBadge(g, rx, 28, 252, 28, new Color(0x10, 0xB9, 0x81), "GALERIA VISUAL · 26 TEMAS");
        g.setColor(new Color(0x94, 0xA3, 0xB8));
        g.setFont(new Font("SansSerif", Font.BOLD, 13));
        g.drawString("Ajustes → Mudar tema", rx + 264, 47);

        // Modal container
        g.setColor(new Color(0x0B, 0x10, 0x1E));
        g.fillRoundRect(rx, ry, rw, rh, 18, 18);
        g.setColor(new Color(0x28, 0x38, 0x5A));
        g.setStroke(new BasicStroke(1.8f));
        g.drawRoundRect(rx, ry, rw, rh, 18, 18);

        // Modal header inside right panel
        g.setColor(new Color(0xFF, 0x2A, 0x55));
        g.fillRoundRect(rx + 18, ry + 16, 4, 22, 2, 2);
        g.setColor(Color.WHITE);
        g.setFont(new Font("SansSerif", Font.BOLD, 14));
        g.drawString("Selecionar Tema (1 – 26)", rx + 30, ry + 32);
        drawBadge(g, rx + rw - 104, ry + 15, 86, 22, new Color(0x10, 0xB9, 0x81), "✓ Tema 24");

        int[] sampleIds = {1, 2, 6, 14, 19, 24};
        String[] sampleNames = {
            "Tema 1 — Padrão", "Tema 2 — Colorido", "Tema 6 — Cinema",
            "Tema 14 — Faixas", "Tema 19 — 4 Ícones", "Tema 24 — Neon ★"
        };

        int cols = 3;
        int cellW = 170, cellH = 126, gapX = 13, gapY = 14;
        int gx = rx + 18, gy = ry + 54;
        for (int i = 0; i < sampleIds.length; i++) {
            int col = i % cols;
            int row = i / cols;
            int cx = gx + col * (cellW + gapX);
            int cy = gy + row * (cellH + gapY);
            boolean is24 = (sampleIds[i] == 24);

            g.setColor(is24 ? new Color(0x1D, 0x1A, 0x35) : new Color(0x14, 0x1B, 0x2D));
            g.fillRoundRect(cx, cy, cellW, cellH, 12, 12);

            BufferedImage th = ImageIO.read(new File(ROOT, "apk\\assets\\theme_previews\\theme_" + sampleIds[i] + ".jpg"));
            drawRoundedImage(g, th, cx + 6, cy + 6, cellW - 12, 89, 8);

            if (is24) {
                drawBadge(g, cx + 10, cy + 10, 56, 16, new Color(0xFF, 0x2A, 0x55), "★ NEON");
                drawBadge(g, cx + cellW - 68, cy + 10, 58, 16, new Color(0x10, 0xB9, 0x81), "✓ ATUAL");
            }

            g.setColor(is24 ? new Color(0xFF, 0x2A, 0x55) : new Color(0x28, 0x38, 0x5A));
            g.setStroke(new BasicStroke(is24 ? 2.4f : 1.1f));
            g.drawRoundRect(cx, cy, cellW, cellH, 12, 12);

            g.setColor(is24 ? new Color(0x6E, 0xE7, 0xB7) : Color.WHITE);
            g.setFont(new Font("SansSerif", Font.BOLD, 11));
            FontMetrics fm = g.getFontMetrics();
            g.drawString(sampleNames[i], cx + (cellW - fm.stringWidth(sampleNames[i])) / 2, cy + cellH - 11);
        }

        // Caption below right panel
        g.setColor(new Color(0xCB, 0xD5, 0xE1));
        g.setFont(new Font("SansSerif", Font.PLAIN, 13));
        g.drawString("Escolha visualmente pela foto com selo ✓ ATUAL · Navegação fluida por toque ou D-Pad", rx + 4, ry + rh + 28);

        g.dispose();

        File out = new File(ROOT, "docs\\assets\\ibo-showcase-ui.jpg");
        Iterator<ImageWriter> writers = ImageIO.getImageWritersByFormatName("jpg");
        ImageWriter writer = writers.next();
        try (ImageOutputStream ios = ImageIO.createImageOutputStream(out)) {
            writer.setOutput(ios);
            ImageWriteParam param = writer.getDefaultWriteParam();
            param.setCompressionMode(ImageWriteParam.MODE_EXPLICIT);
            param.setCompressionQuality(0.92f);
            writer.write(null, new IIOImage(img, null, null), param);
        } finally {
            writer.dispose();
        }
        System.out.println("Generated: " + out.getAbsolutePath() + " (" + out.length() + " bytes)");
    }

    private static void drawRoundedImage(Graphics2D g, BufferedImage src, int x, int y, int w, int h, int rad) {
        Shape old = g.getClip();
        g.setClip(new RoundRectangle2D.Float(x, y, w, h, rad, rad));
        g.drawImage(src, x, y, w, h, null);
        g.setClip(old);
    }

    private static void drawBadge(Graphics2D g, int x, int y, int w, int h, Color bg, String text) {
        g.setColor(bg);
        g.fillRoundRect(x, y, w, h, h / 2, h / 2);
        g.setColor(Color.WHITE);
        g.setFont(new Font("SansSerif", Font.BOLD, h <= 18 ? 9 : 11));
        FontMetrics fm = g.getFontMetrics();
        g.drawString(text, x + (w - fm.stringWidth(text)) / 2, y + (h + fm.getAscent()) / 2 - 2);
    }
}

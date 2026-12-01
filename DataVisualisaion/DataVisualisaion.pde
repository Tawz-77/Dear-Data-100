/* Frustration Garden by Tawfeeq Hussain
 * This is a sketch that visualises the frustrations one feels throughout the day over a period of time.
 * Each micro frustration is depicted as a flower and each flower whilst having identical foundations will differ in screen placement, size and colour based
 * off the key described below:


 * *  Category  : petal colour   (Memory=green, Weather=blue,
 *                               Study/Work=red, Social=yellow,
 *                               Technology=purple)
 *  Intensity : flower size (1 = tiny, 5 = huge)
 *               and petal count (1 = 3 petals ... 5 = 7 petals)
 *  Location  : which zone the flower is planted in
 *                (University = top, Home = bottom left,
 *            :     Commuting = bottom right, Other = middle gap)
 *  Randomness is ONLY used for where in each 'garden bed' a flower is planted.
 */

import java.util.*;

String[] categories = {"Memory", "Weather", "Study/Work", "Social", "Technology"};
color[] catColours;

// Zones: {x, y, width, height}
float[] zUni     = {30,  110, 1200, 300};
float[] zHome    = {30,  450,  480, 410};
float[] zOther   = {530, 450,  200, 410};
float[] zCommute = {750, 450,  480, 410};

ArrayList<Flower> garden = new ArrayList<Flower>();
PGraphics beds;          // ground, zones, title and key: drawn once, reused every frame
boolean breeze = true;

void setup() {
  size(1260, 880);

  catColours = new color[] {
    color( 96, 168,  98),   // Memory: green
    color( 72, 124, 205),   // Weather: blue
    color(214,  72,  76),   // Study/Work: red
    color(243, 202,  64),   // Social: yellow
    color(144,  94, 192)    // Technology: purple
  };

  buildBeds();
  plantGarden();
}

void draw() {
  image(beds, 0, 0);
  float t = millis() / 1000.0;
  for (Flower f : garden) f.plant(t);
}

void keyPressed() {
  if (key == ' ') breeze = !breeze;
}

// ---------- data -> flowers ----------

void plantGarden() {
  randomSeed(7);   // same layout every run
  Table table = loadTable("frustrations.csv", "header");

  for (TableRow row : table.rows()) {
    String category = row.getString("Category");
    String location = row.getString("Location");
    int intensity = row.getInt("Intensity");
    if (category == null || location == null) continue;   // skip blank rows

    Flower f = new Flower(intensity, colourFor(category));
    f.placeIn(zoneFor(location), garden);
    garden.add(f);
  }

  // Flowers lower on the screen are drawn last, so they sit in front
  Collections.sort(garden, new Comparator<Flower>() {
    public int compare(Flower a, Flower b) {
      return Float.compare(a.y, b.y);
    }
  });
}

color colourFor(String category) {
  for (int i = 0; i < categories.length; i++) {
    if (categories[i].equals(category)) return catColours[i];
  }
  return color(150);   // grey fallback for anything unexpected
}

float[] zoneFor(String location) {
  switch (location) {
    case "Home":    return zHome;
    case "Commute": return zCommute;
    case "Uni":     return zUni;
    case "Work":    return zUni;
    default:        return zOther;
  }
}

// ---------- background layer ----------

void buildBeds() {
  beds = createGraphics(width, height);
  beds.beginDraw();
  beds.background(205, 186, 136);

  drawZone(zUni,     "University / Work");
  drawZone(zHome,    "Home");
  drawZone(zOther,   "Other");
  drawZone(zCommute, "Commute");

  beds.fill(80, 66, 52);
  beds.textSize(34);
  beds.textAlign(LEFT, BASELINE);
  beds.text("Frustration Garden", 30, 60);

  drawKey();
  beds.endDraw();
}

void drawZone(float[] z, String label) {
  beds.noStroke();
  beds.fill(120, 90, 60, 70);
  beds.rect(z[0], z[1], z[2], z[3], 20);

  beds.fill(90, 65, 40);
  beds.textSize(20);
  beds.textAlign(LEFT, TOP);
  beds.text(label, z[0] + 15, z[1] + 10);
}

void drawKey() {
  beds.textSize(16);
  beds.textAlign(LEFT, CENTER);
  beds.noStroke();
  for (int i = 0; i < categories.length; i++) {
    float kx = 620 + i * 125;
    beds.fill(catColours[i]);
    beds.ellipse(kx, 50, 16, 16);
    beds.fill(95, 82, 66);
    beds.text(categories[i], kx + 14, 48);
  }
}
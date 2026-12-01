class Flower {
  float x, y;        // base of the stem
  float R;           // size of the flower head
  float stemH;       // stem height
  int nPetals;
  float phase;       // makes each flower sway at a different moment
  color petalCol;

  Flower(int intensity, color petalCol) {
    this.petalCol = petalCol;
    int level = constrain(intensity, 1, 5);
    R = map(level, 1, 5, 9, 40);
    stemH = R * 2.9 + 12;
    nPetals = 2 + level;
    phase = random(TWO_PI);
  }

  // Try up to 80 random spots in the zone; keep the first that isn't too close to another flower
  void placeIn(float[] zone, ArrayList<Flower> others) {
    float px = 0, py = 0;
    for (int tries = 0; tries < 80; tries++) {
      px = random(zone[0] + 40, zone[0] + zone[2] - 40);
      py = random(zone[1] + stemH + R, zone[1] + zone[3] - 20);
      boolean clear = true;
      for (Flower o : others) {
        if (dist(px, py, o.x, o.y) < (R + o.R) * 0.85) { clear = false; break; }
      }
      if (clear) break;
    }
    x = px;
    y = py;
  }

  void plant(float t) {
    float sway = breeze ? sin(t * 1.3 + phase) * 0.05 : 0;
    float hx = x + sway * stemH * 0.5;
    float hy = y - stemH;

    // stem
    stroke(86, 118, 78);
    strokeWeight(map(R, 9, 40, 1.3, 3.4));
    line(x, y, hx, hy);

    // leaves
    noStroke();
    fill(86, 118, 78);
    float leaf = R * 0.65;
    for (int i = 0; i < 2; i++) {
      float along = (i == 0) ? 0.35 : 0.58;
      float side  = (i == 0) ? -1 : 1;
      pushMatrix();
      translate(lerp(x, hx, along), lerp(y, hy, along));
      rotate(side * PI / 3.2);
      ellipse(side * leaf * 0.5, 0, leaf, leaf * 0.38);
      popMatrix();
    }

    // head
    pushMatrix();
    translate(hx, hy);
    rotate(sway * 2);
    fill(petalCol);
    for (int i = 0; i < nPetals; i++) {
      pushMatrix();
      rotate(i * TWO_PI / nPetals);
      ellipse(0, -R * 0.5, R * 0.36, R * 0.7);
      popMatrix();
    }
    fill(95, 62, 40);
    ellipse(0, 0, R * 0.56, R * 0.56);
    popMatrix();
  }
}
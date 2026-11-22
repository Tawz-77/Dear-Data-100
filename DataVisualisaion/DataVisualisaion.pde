/* Frustration Garden by Tawfeeq Hussain
 * This is a sketch that visualises the frustrations one feels throughout the day over a period of time.
 * Each micro frustration is depicted as a flower and each flower whilst having identical foundations will differ in screen placement, size and colour based
 * off the key described below:


 * *  Category  : petal colour   (Memory=green, Travel=blue,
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
 color [] catColours;
 Table table;
 int intenstiy;
 boolean isNull = true;

 ArrayList<Flower> garden = new ArrayList<Flower>();  // All data points

void setup() {
    size(1260, 880);
    background(205,186, 136);
    table = loadTable("frustrations.csv", "header");
    println(table.getRowCount());
    for (TableRow row : table.rows()) {
        String location = row.getString("Location");
        String category = row.getString("Category");
        int intensity = row.getInt("Intensity");
        println(category, location, intensity);
    }


}


 


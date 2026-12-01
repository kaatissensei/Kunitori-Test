# How to Make a Kunitori Map
Sorry to anyone who forked the original. Future expansions were an afterthought. But I have reorganized everything to make it easier and minimized the number of things that need to be changed. 99% will be done in the maps folder. The only code that needs to be changed is a single array in the globals script that lists working maps.

### Finding a Map
- First, find an image of your map. I recommend an SVG from Wikipedia Commons as they have each state/prefecture/other division in different Photoshop layers.
- Open the file in a photo editor (I recommend Photopea.com if you don’t have one), and make the canvas size 1920x1080. All images must be the same size.
- Leave room for the scores. The size of the scorebox is fairly adjustable. Japan uses 830x460px. World uses 370x730px. Classes with 9-10 teams will extend to about 1000px. The scorebox can be Horizontal or Vertical.

### Division Images (Prefectures, states, provinces, etc.)
- The reason for getting an SVG or similar image is that each division is saved as a separate layer. This will let you use the Export Layers option and save each one as a separate image. Make sure you don’t choose to cut the transparent parts, because all images need to be the same size.
- The annoying part: Each layer must be named “## Name” or “##_Name” (e.g. “01 Hokkaido”). You must include the leading zero (i.e 01, 02…). This is the order that it will put the divisions in and how it will keep track of each area. The actual order is somewhat arbitrary. Japan has a designated number for each prefecture (roughly in order from north to south), but other countries aren’t as clean. I considered things like the order of statehood for the US, but the numbers were too scattered. So I just settled for making sure that each number touched the next and previous numbers. World was a little more scattered, but countries in the same region (as decided by the game Risk) would have sequential numbers.
The name you put in the file is what will be used in-game.
- File > Export Layers

### Background Layer
- We want to add some shallow water around the map to help it stand out and just look better. Make a copy of all the map layers and merge them into one layer. Select the country/region with the magic wand tool (it might be easier to select the ocean, then invert the selection).
- Select > Modify > Expand. I think around 20px should be good. Fill in the area with light blue (Hex #9dc3e6). 
- Make a second layer under that one. Repeat and Expand another 40(ish)px. Fill that in with medium blue (Hex #5b9bd5). 
- Save/export as a single layer named “Country_outline.png” (replacing “Country” with the name of your country/region).

Numbers Layer
With an image of the map underneath, make a new layer for the numbers.
I use the font FOT-Seurot Pro Bold for the numbers. Depending on the size of the divisions, font size 40-50 should work, with a 3px border/stroke. 
Save all the numbers as one merged png image named “Country_numbers.png”

### Routes Layer
- Same as above, but connect ports with dashed lines. Just add any that make sense or that get around unwanted bottlenecks. You can also use this for other map lines like the boxes around Alaska and Hawaii.
- Save as a single image named “Country_routes.png”

### In Godot
Copy the template. The file structure should be as follows:
	Country
		-divisions
			-01 div1name
			-02 div2name…
		-map_bg
			-Country_numbers.png
			-Country_outline.png
			-Country_routes.png
		CountryMap.tres (The settings file, see below)
Country_map.png (An image of the country. Used for the map select menu)
		

### Country_Map.tres
This is the file where you will adjust the size/position/scale of both the Map and the Scores Box.
First, change the Map Name to the name of your country/region.
If you already adjusted the map in the photo editor, you may not need to change any of the map variables.
Adjust the Score size and position as needed. Bigger maps may need to use a 0.9 scale.

### Lastly
To add your map to the Map Select Menu, add the Map name to the array at the bottom of globals.gd.

If you do make another Map and get it working, feel free to send it to me and I may add it to the official version. Of course I will credit you under the map on the selection screen. You can submit it to Github or email it.

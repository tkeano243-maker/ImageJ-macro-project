windowname = getInfo("image.title")

run("Duplicate...", "duplicate channels=2");

run("Subtract Background...", "rolling=50");
selectImage(windowname);
run("Duplicate...", "duplicate channels=3");
run("Subtract Background...", "rolling=50");
selectImage(windowname);
run("Duplicate...", "duplicate channels=1");
imageCalculator("Subtract create", windowname + "-1",windowname + "-2");
run("Merge Channels...", "c2=[Result of " + windowname +  "-1] c4=["+windowname +"-3] create");
run("Gaussian Blur...", "sigma=2");
close("\\Others");
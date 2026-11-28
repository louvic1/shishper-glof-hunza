[out:json][timeout:120];
(
  way["highway"~"trunk|primary|secondary|tertiary"](36.26,74.50,36.46,74.70);
  way["bridge"]["highway"](36.26,74.50,36.46,74.70);
  way["waterway"~"river|stream"](36.26,74.50,36.46,74.70);
  node["place"~"town|village|hamlet|suburb|locality"](36.26,74.50,36.46,74.70);
  way["natural"="glacier"](36.26,74.50,36.46,74.70);
);
out geom;

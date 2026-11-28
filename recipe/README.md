# Baghadratomseri havelvats (Flutter)

## Inch en Future-y ev await-y
**Future**-y arzheq e, vor@ der patrast che ev kstacvi apagayum (orinak` spaseluc kam tvyal berneluc heto): Ayn karogh e avartvel tvyalov kam sxalov:
**await**-y ogtagorcvum e `async` funkciayi nersum, vorpeszi kod@ spasi minchev `Future`-y avartvi, ev miayn dranits heto sharunaki hajord togh@:

## Inchu e Future-y initState-um, voch te build-um
`initState`-y ashxatum e miayn mek angam` ekran@ stexcvelis, isk `build`-y karogh e kanchvel shat angamner (orinak` `setState` anelis kam filtr @ntrelis): Ete `Future`-y stexcneq `build`-i mej, amen verakarucman zhamanak nor bernum ksksvi, isk filtr seghmelis cucak@ krkin kbernvi:

## Inchpes e ashxatum «Krkin pordzel» kochak@
Erb bernman zhamanak sxal e linum, ekranin erevum e «Krkin pordzel» kochak@: Ayn seghmelis kanchvum e `_reloadRecipes()` funkciayi mijocov, vor@ `setState`-i mijocov `_recipesFuture`-in norits e veragrum `_repository.fetchRecipes()`: `FutureBuilder`-y tesnum e nor `Future`-y, cuyc e talis bernman spinner-@ ev krkin pordzum e stanal tvyalner@:
clean_ingredients(dish_name, dish_ingredients) = (dish_name, Set(dish_ingredients))

function check_drinks(drink_name, drink_ingredients)
    isdisjoint(drink_ingredients, ALCOHOLS) ? "$drink_name Mocktail" : "$drink_name Cocktail"
end

function categorize_dish(dish_name, dish_ingredients)
    dish_ingredients ⊆ VEGAN ? "$dish_name: VEGAN" : 
    dish_ingredients ⊆ VEGETARIAN ? "$dish_name: VEGETARIAN" : 
    dish_ingredients ⊆ PALEO ? "$dish_name: PALEO" : 
    dish_ingredients ⊆ KETO ? "$dish_name: KETO" : OMNIVORE
end

tag_special_ingredients(dish) = (dish[1], Set(dish[2]) ∩ SPECIAL_INGREDIENTS)

function compile_ingredients(dishes)
    result = Set()
    for d in dishes
        result = result ∪ d
    end
    result
end

separate_appetizers(dishes, appetizers) = collect(setdiff(Set(dishes), Set(appetizers)))

singleton_ingredients(dishes, intersection) = setdiff(compile_ingredients(dishes), intersection)

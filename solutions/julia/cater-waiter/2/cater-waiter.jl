clean_ingredients(dish_name, dish_ingredients) = (dish_name, Set(dish_ingredients))

function check_drinks(drink_name, drink_ingredients)
    drink_name * (isdisjoint(drink_ingredients, ALCOHOLS) ? " Mocktail" : " Cocktail")
end

function categorize_dish(dish_name, dish_ingredients)
    for c in (VEGAN=>"VEGAN", VEGETARIAN=>"VEGETARIAN", PALEO=>"PALEO", KETO=>"KETO", OMNIVORE=>"OMNIVORE")
        dish_ingredients ⊆ c.first && return "$dish_name: $(c.second)"
    end
end

tag_special_ingredients(dish) = (dish[1], Set(dish[2]) ∩ SPECIAL_INGREDIENTS)

compile_ingredients(dishes) = union(dishes...)

separate_appetizers(dishes, appetizers) = collect(setdiff(Set(dishes), Set(appetizers)))

singleton_ingredients(dishes, intersection) = setdiff(union(dishes...), intersection)

extends Node
var precyzja = 0
var szybkosc = 0
var sila = 0
var energy = 3
var max_energy = 3

var challange_mode = false

var question_pool = ["intro"] #the pool of questions player is learning 
var question_bag = [] #here we put questions in a dictionary form from which random ones are pulled with shuffle

var text_list = [["intro", "1"],["intro_szkola", "1"],["komunikacja", "1"], ["komunikacja", "idiomy" ], ["komunikacja", "mimika" ]]
var repeats = 0 

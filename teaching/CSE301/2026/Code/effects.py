import random

def square(x):
    y = x ** 2
    return y

def square_debug(x):
    y = x ** 2
    print("Squaring {} gives {}!!".format(x, y))
    return y

def exp_by_input(x):
    k = int(input("Enter exponent: "))
    y = x ** k
    return y

def exp_by_random(x):
    k = random.randrange(0,10)
    y = x ** k
    return y

k = 0
def exp_by_counter(x):
    global k
    y = x ** k
    k = k + 1
    return y

def exp_gen(x):
    for k in range(0,10):
        y = x ** k
        yield y

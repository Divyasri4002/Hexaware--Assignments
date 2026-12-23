coins = [10, 5, 1]
amount = 28

for coin in coins:
    count = amount // coin
    amount = amount % coin
    print(coin, ":", count)
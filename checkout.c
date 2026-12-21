int checkout(int member, int coupon, int express,
             int gift, int pickup, int count) {
    int units = count & 15;
    int price = 20;
    int goods = units * price;
    int standard = goods;
    int special = goods;
    int shipping = 0;
    int points = 0;
    int wrapping = 0;

    int *regular = &standard;
    int *vip = &special;
    int *fee = &shipping;
    int *bonus = &points;
    int *pack = &wrapping;

    int *chosen;
    if (member) {
        chosen = vip;
    } else {
        chosen = regular;
    }

    int *discounted = vip;
    int *credit = bonus;
    int *delivery = fee;

    if (coupon) {
        *discounted = goods * 8 / 10;
    } else {
        *discounted = goods * 9 / 10;
    }

    if (express) {
        *delivery = 15;
    } else {
        *delivery = 6;
    }

    if (gift) {
        *pack = units * 2;
    } else {
        *pack = 0;
    }

    if (member) {
        *credit = units * 5;
    } else {
        *credit = units;
    }

    if (pickup) {
        *fee = 0;
    }

    int reward = *bonus;
    int subtotal = *chosen;
    int giftCost = *pack;
    int postage = *fee;
    int receipt = reward + giftCost;
    int total = subtotal + postage;
    return total;
}

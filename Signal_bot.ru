import os
import ccxt
import requests

BOT_TOKEN = os.getenv("BOT_TOKEN")
CHAT_ID = os.getenv("CHAT_ID")

exchange = ccxt.binance({"enableRateLimit": True})

def get_price(timeframe):
    candles = exchange.fetch_ohlcv(
        "BTC/USDT",
        timeframe=timeframe,
        limit=2
    )

    entry = float(candles[-2][4])

    buy_tp = entry * 1.01
    buy_sl = entry * 0.99

    sell_tp = entry * 0.99
    sell_sl = entry * 1.01

    return (
        f"BTC/USDT | {timeframe}\n"
        f"Entry: {entry:.2f}\n\n"
        f"BUY demo:\n"
        f"TP: {buy_tp:.2f}\n"
        f"SL: {buy_sl:.2f}\n\n"
        f"SELL demo:\n"
        f"TP: {sell_tp:.2f}\n"
        f"SL: {sell_sl:.2f}\n"
        "Demo hisob-kitob — savdo signali emas."
    )

def main():
    for timeframe in ["5m", "15m"]:
        message = get_price(timeframe)

        requests.post(
            f"https://api.telegram.org/bot{BOT_TOKEN}/sendMessage",
            data={"chat_id": CHAT_ID, "text": message},
            timeout=20
        ).raise_for_status()

if __name__ == "__main__":
    main()

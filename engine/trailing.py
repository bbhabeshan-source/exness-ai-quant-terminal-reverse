"""Profit-only trailing stop."""


def next_lock(profit: float, prev: float, start: float, gap: float) -> float:
    """Locked profit in USD (0 = not armed). Never moves down."""
    if profit < start - 1e-9:
        return prev
    return max(prev, profit - gap)

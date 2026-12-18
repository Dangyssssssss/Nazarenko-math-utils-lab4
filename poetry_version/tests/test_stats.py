import pytest
from math_utils import mean, variance


def test_mean_basic():
    assert mean([1, 2, 3]) == 2


def test_variance_basic():
    assert pytest.approx(2 / 3) == variance([1, 2, 3])


def test_empty_mean_raises():
    with pytest.raises(ValueError):
        mean([])


def test_empty_variance_raises():
    with pytest.raises(ValueError):
        variance([])

def test_mean_generator():
    values = (x for x in range(1, 6))
    assert mean(values) == 3


def test_variance_large_sequence():
    values = list(range(1, 101))
    assert variance(values) == pytest.approx(833.25)
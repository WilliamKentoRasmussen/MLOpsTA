import torch
from torch.utils.data import Dataset

from example_project.data import RockPaperScissors


def test_rock_paper_scissors(tmp_path):
    """Test the RockPaperScissors class on a small generated dataset."""
    torch.save(torch.zeros(4, 3, 64, 64, dtype=torch.uint8), tmp_path / "train_images.pt")
    torch.save(torch.tensor([0, 1, 2, 0]), tmp_path / "train_target.pt")
    dataset = RockPaperScissors(tmp_path, train=True)
    assert isinstance(dataset, Dataset)
    assert len(dataset) == 4
    assert dataset[0][0].shape == (3, 64, 64)

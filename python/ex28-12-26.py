# LeetCode: Rotate Array
# Dificuldade: Média
# Objetivo: Colocar os k últimos elementos da array no ínicio
class Solution:
    def rotate(self, nums: list[int], k: int) -> None:
        k %= len(nums)
        rotate = []
        for i in range(len(nums) - k, len(nums)):
            rotate.append(nums[i])
        for j in range(0, len(nums) - k):
            rotate.append(nums[j])
        for l in range(0, len(nums)):
            nums[l] = rotate[l]
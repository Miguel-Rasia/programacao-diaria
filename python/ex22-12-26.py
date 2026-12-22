# LeetCode: Valid Palindrome
# Dificuldade: Fácil
# Objetivo: Identificar se uma palavra é um palíndromo
class Solution:
    def isPalindrome(self, s: str) -> bool:
        string = ""
        for letter in s:
            if letter.isalnum():
                string += letter.lower()

        start = 0
        end = len(string) - 1

        while start < end:
            if string[start] != string[end]:
                return False
            start += 1
            end -= 1

        return True
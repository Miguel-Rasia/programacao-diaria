# LeetCode: Find the Index of the First Occurrence in a String
# Dificuldade: Fácil
# Objetivo: Descobrir o índice da primeira ocorrência de uma string dentro de outra
class Solution:
    def strStr(self, haystack: str, needle: str) -> int:
        j = 0
        while j <= len(haystack) - len(needle):
            i = 0
            while i < len(needle) and haystack[j+i] == needle[i]:
                i += 1
            if i == len(needle):
                return j
            j += 1
        return -1 
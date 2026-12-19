# LeetCode: Longest Common Prefix
# Dificuldade: Fácil
# Objetivo: Encontrar o maior prefixo em comum com todas as strings
class Solution:
    def longestCommonPrefix(self, strs: list[str]) -> str:
        strs.sort()
        prefix = ""
        i = 0
        strings = len(strs)

        while i < len(strs[0]):
            if strs[0][i] == strs[strings - 1][i]:
                prefix += strs[0][i]
            else:
                break
            i += 1
        
        return prefix
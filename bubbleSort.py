def bubble_sort_matricula(v):
    N = len(v)
    trocas = 0
    passadas = 0

    while True:
        trocou = 0
        passadas += 1

        for j in range(N - 1):
            if v[j + 1] < v[j]:
                v[j], v[j + 1] = v[j + 1], v[j]
                trocas += 1
                trocou = 1

        if trocou != 1:
            break

    return v, trocas, passadas


# Coloque os 8 dígitos da sua matrícula aqui:
matricula = [2, 5, 2, 0, 4, 1, 3, 6]

ordenado, trocas, passadas = bubble_sort_matricula(matricula)

print(f"Vetor ordenado (MEM[48..55]): {ordenado}")
print(f"Trocas (MEM[42]):   {trocas} (0x{trocas:04X})")
print(f"Passadas (MEM[43]): {passadas} (0x{passadas:04X})")


variaveis_entrada = readlines("valores_x.txt")
variaveis_entrada = parse.(Int, variaveis_entrada)

valores_xyz = Dict("x1" => variaveis_entrada[1], "x2" => variaveis_entrada[2], "x3" => variaveis_entrada[3], 
"x4" => variaveis_entrada[4], "y" =>0, "z1" => 0, "z2" => 0, "z3" => 0, "z4" => 0)
println(valores_xyz)

instrucao_L = [
    ("diminuir","x1"),
    ("aumentar", "y")
]

posicao = 1
operacao = instrucao_L[posicao][1]
variavel = instrucao_L[posicao][2]

if operacao == "diminuir"
    if valores_xyz[variavel] > 0
    valores_xyz[variavel] -= 1
    end
elseif operacao == "aumentar"
    valores_xyz[variavel] += 1
end
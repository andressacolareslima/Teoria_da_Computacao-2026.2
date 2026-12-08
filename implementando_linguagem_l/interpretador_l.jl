function main()

variaveis_entrada = readlines("valores_x.txt")
variaveis_entrada = parse.(Int, variaveis_entrada)

memoria_lipL = Dict("x1" => variaveis_entrada[1], "x2" => variaveis_entrada[2], "x3" => variaveis_entrada[3], 
"x4" => variaveis_entrada[4], "y" =>0, "z1" => 0, "z2" => 0, "z3" => 0, "z4" => 0)
println(memoria_lipL)

instrucao_L = [
    ("diminuir","x1"),
    ("aumentar", "y")
]

rotulos_goto = Dict("A" => 1, "B" => 3, "C" => 5)

posicao = 1

while posicao <= length(instrucao_L)
    operacao = instrucao_L[posicao][1]
    variavel = instrucao_L[posicao][2]

    if operacao == "diminuir"
        if memoria_lipL[variavel] > 0
        memoria_lipL[variavel] -= 1
        end
    elseif operacao == "aumentar"
        memoria_lipL[variavel] += 1
    end
    elseif operacao == "goto"
        if memoria_lipL[variavel] != 0
    end
    posicao += 1

    println(memoria_lipL)
end

end
main()
def ler_instrucao(estado_instrucao, simbolo_lido)
    instrucao_atual = $instrucoes[(estado_instrucao + " " + simbolo_lido).to_s]
    if instrucao_atual.nil?
        $finalizada = true
        return nil, nil
    end
    instrucao_atual = instrucao_atual.split


    simbolo_escrito = instrucao_atual[0]
    estado_novo = instrucao_atual[1]

    return simbolo_escrito, estado_novo
end

def executar_instrucao(simbolo_escrito, estado_novo)
    if simbolo_escrito.eql? "R" or simbolo_escrito.eql? "L"
        mudar_cabecote(simbolo_escrito)
    else  
        $fita[$cabecote] = simbolo_escrito 
    end
    $estado_atual = estado_novo
end

def mudar_cabecote(direcao)
    if direcao.eql? "R"
        if $cabecote >= $fita.length-1
            $fita.push("B")
        end
        $cabecote = $cabecote+1
    end
    if direcao.eql? "L"
        if $cabecote == 0
            $fita.unshift("B")
        else
            $cabecote = $cabecote-1
        end
    end
end

# lendo instruções de um arquivo
def preencher_instrucoes(arquivo)
    File.open(arquivo, chomp: false).each do |line|
        if !line[0].eql? "#" 
            instrucao_elementos = line.split
            chave = (instrucao_elementos[0]+" "+instrucao_elementos[1]).to_s
            valor = (instrucao_elementos[2]+" "+instrucao_elementos[3]).to_s
            $instrucoes[chave] = valor
        end
    end
end

def ler_inputs()
    puts "Insira o nome do arquivo que contém as instruções: "
    arquivo = "./"
    arquivo += gets.chomp
    puts "Insira a entrada: "
    $fita = gets.chomp.chars
    preencher_instrucoes(arquivo)
end

$instrucoes = Hash.new
$fita = Array.new
$estado_atual = "q1"
$cabecote = 0
$finalizada = false

ler_inputs()

while(!$finalizada)
    simbolo_escrito, estado_novo = ler_instrucao($estado_atual, $fita[$cabecote])
    if $finalizada == true
        break
    end
    executar_instrucao(simbolo_escrito, estado_novo)
end

puts "Execução finalizada. Estado final da fita: " + $fita.to_s
puts "Posição do cabeçote: " + $cabecote.to_s

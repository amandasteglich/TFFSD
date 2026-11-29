/*
 * TEST BENCH PARA A NANO CPU - VERSÃO DO ALUNO - Prof. Fernando Gehm Moraes - 16/novembro/2026
*/

  timeunit 1ns;
  timeprecision 1ps;

module nanoCPU_TB;

  import nanoCPU_pkg::*;


  // number of memory positions printed at the end of the simulation
  localparam int K = 60;

  logic ck, rst, we, ce;
  logic [15:0] dataR, dataW;
  logic [7:0] address;

  // Memory array signal for 256 x 16-bit positions
  typedef logic [15:0] memory_array_t [0:255];
  memory_array_t memory;

  // programa inicial: inicializa R0 e R1 (slide 15)
  // nas atividades, acrescentar novas instruções neste vetor
  memory_array_t memoryB = '{
    0: 'h01E0, // R0 = PMEM[30]
    1: 'h01F1, // R1 = PMEM[31]
    2: 'h0202, // R2 = PMEM[32] //ATIVIDADE 1: B) Completar
    3: 'h0213, // R3 = PMEM[33] //ATIVIDADE 1: B) Completar
    // ATIVIDADE 4: Acrescentar código em binário ao testbench:
    4: 'h6003, // SOMA (R0 <- R0 + R3)
    5: 'h5101, // SUB (R1 <- R0 – R1)
    6: 'h4300, // XOR (R3 <- R0 xor R0)
    7: 'h7210, // LESS (R2 <- R1 < R0)
    // ATIVIDADE 5: Teste de escrita na memória:
    8: 'h10F0, //R0 (5555) na pos 15
    9: 'h1101, //R1 (3333) na pos 16
    10: 'h1112, //R2 (0001) na pos 17
    // ATIVIDADE 7:
    11: 'h3FF2, // branch to 255 (xFF) if R2=1, salto condicional para endereço 255 se R2=1
    20: 'h8000, // INC R0 (R0 <- R0 + 1)
    21: 'h8110, // INC R1 (R1 <- R1 + 1)
    22: 'h9220, // DEC R2 (R2 <- R2 - 1)
    23: 'h9330, // DEC R3 (R3 <- R3 - 1)
    24: 'hF000, // NOVO FIM
    30: 'h1111,
    31: 'h2222,
    32: 'h3333,
    33: 'h4444,
    255: 'h2140, //ATIVIDADE 7: unconditional jump to 20 (x14), no endereço 255 salta para endereço 20 ((14)16)
  default: 'h0000
  };

// ATIVIDADE 8: Executar programa exemplo:
  memory_array_t memoryH = '{
    0: 'h4000,  //xor entre R0, R0, R0
    1: 'h4111,  //xor entre R1, R1, R1
    2: 'h0093,  //read na posição 9(valor 10) e bota no R3(reg3)
    3: 'h6110,  //add R1, R1, R0 é a = a + i
    4: 'h8000,  //inc R0, R0 é basicamente R0++
    5: 'h7203,  //menor R2, R0, R3 = R2 recebe 1(true) se i<10 se não recebe 0(false)
    6: 'h3032,  //saldo cond 3, R2 = se R2 for 1(true) volta pra 3(instrução 3)
    7: 'h10A1,  //write R1, 10 = escreve a na posição 10
    8: 'hF000,  //fim
    9: 'h000A,  //valor 10
    default: 'h0000
  };

  // ATIVIDADE 9: Ordenar a matrícula: A)
  memory_array_t memoryM = '{
    0:  'h4000, //xor entre R0, R0, R0(zerar R0)
    1:  'h12A0, //write R0(0) no endereço 42(trocas) 
    2:  'h12B0, //write R0(0) no endereço 43(passadas)  
    3:  'h0290, //read mem[41](48) pro R0 
    4:  'h0281, //read mem[40](8) pro R1 
    5:  'h6001, //somar R0 + R1 e guardar em R0
    6:  'h9000, //dec no R0 pro bubbleSort não estourar o vetor e comparar com endereço fora dele 
    7:  'h12D0, //write R0(55) no endereço 45(ponteiro para final do vetor) 
    8:  'h4000, //xor entre R0, R0, R0(zerar R0)
    9:  'h12C0, //write R0(0) no endereço 44(trocou)  
    10: 'h02B0, //read mem[43](0) pro R0 
    11: 'h8000, //inc em R0(R0++) 
    12: 'h12B0, //write R0(1) pro endereço 43(passadas)
    13: 'h0290, //read mem[41](48) pro R0(ponteiro pro começo do vetor)
    14: 'h4111, //xor entre R1, R1, R1(zerar R1)
    15: 'h6101, //add (R1=R0+R1)
    16: 'h8111, //inc em R1(R1++)
    17: 'hA002, //read_ind pra ler o valor de v[j] em R2
    18: 'hA013, //read_ind pra ler o valor de v[j+1] em R3
    19: 'h7232, //comparar menor (R3<R2) e salvar em R2
    20: 'h3162, //salto cond. = se R2==1, vai pra linha 22
    21: 'h21F0, //jmp = senão, pula troca e vai pra linha 31
    22: 'hA002, //read_ind pra ler o valor de v[j] em R2
    23: 'hB003, //write_ind pra escrever o valor de R3(v[j+1]) em R0
    24: 'hB012, //write_ind pra escrever o valor de R2(v[j]) em R1
    25: 'h4222, //xor entre R2, R2, R2(zerar R2)
    26: 'h8222, //inc em R2(R2++)
    27: 'h12C2, //write R2 pro endereço 44(trocou = 1)
    28: 'h02A2, //read mem[42] pro R2
    29: 'h8222, //inc em R2(R2++)
    30: 'h12A2, //write R2 pro endereço 42(trocas)
    31: 'h8000, //inc em R0(R0++)
    32: 'h02D1, //read mem[45] pro R1(ponteiro pro fim do vetor)
    33: 'h7201, //comparar menor (R0 < R1) e salvar em R2
    34: 'h30E2, //salto cond. = se R2==1, vai pra linha 14
    35: 'h02C2, //read mem[44] em R2(trocou)
    36: 'h3082, //salto cond. = se R2==1, vai pra linha 8
    37: 'hF000, //FINALMENTE ACABOU
    38: 'h0000, //
    39: 'h0000, //
    40: 'h0008, // N: número de elementos (8)
    41: 'h0030, // ponteiro para o vetor (endereço 48)
    42: 'h0000, // resultado: total de trocas
    43: 'h0000, // resultado: total de passadas
    44: 'h0000, // variável auxiliar (ex: trocou)
    45: 'h0000, // variável auxiliar (ex: endereço final)
    46: 'h0000, // variável auxiliar
    47: 'h0000, // variável auxiliar
    48: 'h0002, // 2 - 1º dígito da matrícula
    49: 'h0005, // 5 - 2º dígito da matrícula
    50: 'h0002, // 2 - 3º dígito da matrícula
    51: 'h0000, // 0 - 4º dígito da matrícula
    52: 'h0004, // 4 - 5º dígito da matrícula
    53: 'h0001, // 1 - 6º dígito da matrícula
    54: 'h0003, // 3 - 7º dígito da matrícula
    55: 'h0006, // 6 - 8º dígito da matrícula
    default: 'h0000
  };

  initial memory = memoryM;  // program to load into the memory

  // Generate clock and reset signals
  initial begin
    ck = 1'b0;
    rst = 1'b1;
    #2 rst = 1'b0;
  end

  always #1 ck = ~ck;

  // Waveform dump (open with: gtkwave dump.fst)
  initial begin
    $dumpfile("dump.fst");
    $dumpvars(0, nanoCPU_TB);
  end

  // End of simulation: CPU reached the 'fim' state
  // prints the registers and the first K memory positions, 5 per line:
  initial begin
    bit is_code;
    instType inst;
    string info;

    wait (CPU.EA == CPU.fim);
    @(posedge ck);

    $display("Fim da simulacao: \n R0 = %h   R1 = %h    R2 = %h   R3 = %h",
                 CPU.reg_bank[0], CPU.reg_bank[1], CPU.reg_bank[2], CPU.reg_bank[3]);

    $display("Memoria - primeiras %0d posicoes (end: conteudo instrucao/dado):", K);
    is_code = 1;
    for (int i = 0; i < K; i++) begin
      inst = instType'(memory[i][15:12]);    // opcode -> instruction
      info = is_code ? inst.name() : $sformatf("%0d", memory[i]);
      while (info.len() < 10) info = {info, " "};   // fixed column width
      $write("%3d: %h %s", i, memory[i], info);
      if (i % 5 == 4 || i == K-1)
        $write("\n");
      else
        $write("| ");
      if (inst == iEND)
        is_code = 0;
    end
    # 10  $finish;
  end

  // Instantiate the NanoCPU
  NanoCPU CPU (
    .ck(ck),
    .rst(rst),
    .address(address),
    .dataR(dataR),
    .dataW(dataW),
    .ce(ce),
    .we(we)
  );

  // Write to memory
  always @(posedge ck) begin
    if (we) begin
      memory[address] <= dataW;
    end
  end

  // Read from memory
  assign dataR = memory[address];

endmodule

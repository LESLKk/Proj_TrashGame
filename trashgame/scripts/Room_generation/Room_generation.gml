#macro SIZE 64

#macro GRID_W 20
#macro GRID_H 16


#macro GRID_X 10
#macro GRID_Y 8


#macro MAX_SALAS 20
#macro MIN_SALAS 10
		
// Identificação de portas (cálculo binário) 
#macro PORTA_C 1 
#macro PORTA_D 2 
#macro PORTA_B 4
#macro PORTA_E 8

//CRIANDO LISTA DE TIPOS DE SALASSSSS

enum TIPO_SALA
{
	vazio,
	normal,
	inicio,
	boss,
	tesouro
}

// funcao pra criar a gridsadlkjfh nsadlkjdfhaslk

function create_grid()
{
	var _grid = [0,0];
	
	//preenchendo sapoha
	
	for(var i  = 0;i < GRID_W;i++)
	{
		for(var j  = 0;j < GRID_H;j++)
		{
			_grid[i,j] = 0;
		}
	}
	
	//TODO chamar o create rooms
	var _gridModf = create_rooms(_grid);
	
	return _gridModf;
}

//fuuncao pra criar as salinhas legaissss

function create_rooms(_grid)
{
	//definindo a sala inicial
	
	var _x = GRID_X;
	var _y = GRID_Y;
	
	var _sala = {
					x: _x,
					y: _y
	};
	
	var _listaSalas = [_sala];
	
	//AVISANDO QUE ESSA POSICAO TEM A SALA INICIAL
	
	_grid[_x,_y] = TIPO_SALA.inicio;
	
	//preciso saber a direcao da proxima
	
	var _direcoes = [
				[1,0], //direitsaaaaa              0
				[0,-1], // cimaaasadsaa            1
				[-1,0], //esquerdadsadew           2
				[0,1] // baixxooeodssajdaksdj      3
	]
	
	//tem que escolher de forma aleatoria
	
	var _dir = irandom(3);
	
	
	//definindo a quantidade de salas
	
	var  _qntdSalas = irandom_range(MIN_SALAS,MAX_SALAS);
	
	//condicao de encerramento do while se der ruimm
	
	var _tentativas = 1000;
	
	while(_qntdSalas > 0)
	{
		_tentativas--;
		
		if(_tentativas<=0) break;
		
		//mudando de direcao com base em, chances
		var _chance = random(100);
		
		if(_chance<50) _dir = irandom(3);
		
		
		
		
		//decidindo pra onde ir
		var _dirX = _x + _direcoes[_dir,0];
		var _dirY = _y + _direcoes[_dir,1];
		
		//garantindo que eu n to indo pra fora da grid
		
		if(_dirX < 0 or _dirY < 0 or _dirX > GRID_W-1  or _dirY> GRID_H -1) continue;
		
		// checando se a proxima saqla ta livre ou n
		
		var _proxSala = _grid[_dirX,_dirY];
		if(_proxSala != TIPO_SALA.vazio)continue;
		
		//vendo quantos vizinhos tem pra n ficar fazendo bolota
		var _qntdViz = count_neigh(_grid,_dirX,_dirY);
		
		// se tem mts vizinhos ele volta pro comeco
		if(_qntdViz > 1)
		{
			//tem chance de voltar pro comeco
			_chance = irandom(100);
			if(_chance<30)
			{
				_x = GRID_X;
				_y = GRID_Y;
				continue;
				
				
			}
			else if(_chance < 90)
			{
				// volto pro meio da lista se a lista de saslas for grande o suficiente
				var _tamLista = array_length(_listaSalas);
				if(_tamLista > 8){
					var _indice = _tamLista div 2;
					var _pos = _listaSalas[_indice];
					
					//atualizando a posicao x e y
					_x = _pos.x;
					_y = _pos.y;
					
				}
			}
		}
		
		//avisando que a sala atual e normal
		_grid[_dirX,_dirY] = TIPO_SALA.normal;
		
		//diminuindo a quantidade de salas que pode
		_qntdSalas--;
		
		// atualizando a posicao 
		_x = _dirX;
		_y = _dirY;		
		
		//criei a sala e coloca ela na lista de salas
		
		array_push(_listaSalas, {x: _x, y: _y});
		
		
		
		
		
		
		
		
	}
	
	
	var _dados = 
	{
		grid	: _grid,
		lista	: _listaSalas
	}
	//fazendo ele criar as outras salas sakjdfhasjklhfdsodklajlfgvhjozxafsgdluikv sDH
	
	
	//devolvendo a grid modificada
	return _dados;
}







//funcao pra checar quantos vizinhos tem
function count_neigh(_grid,_x,_y)
{
	var _qntdViz = 0
	
	var _direcoes = [[1,0],[0,-1],[-1,0],[0,1]];
	
	//checando os vizinhos
	
	for(var i = 0; i<4;i++)
	{
		var _vx = _x + _direcoes[i,0];
		var _vy = _y + _direcoes[i,1];
		
		//garantindo que eu sop vou olhar dentro da grid
		if(_vx < 0 or _vy < 0 or _vx > GRID_W-1  or _vy> GRID_H -1) continue;
		
		var _vizinho = _grid[_vx,_vy];
		
		//se o vizinho n for vazio vizinho ++
		if(_vizinho != TIPO_SALA.vazio) _qntdViz++;
	}
	
	return _qntdViz;
}


function detect_ports(_grid, _listaSalas)
{
	var _ports = [0,0];
	var _qntdSalas = array_length(_listaSalas);
	
	//preenchendo array dasa portas
	
	for(var i = 0;i < GRID_W;i++)
	{
		for(var j = 0;j < GRID_H;j++)
		{
			_ports[i,j] = 0;
		}
	}
	
	//olhando pela minha lista de salas
	for(var i = 0; i < _qntdSalas; i++)
	{
		//pegando a sala atual
		var _atual = _listaSalas[i];
		
		var _x = _atual.x;
		var _y = _atual.y;
		
		//definindo portas no array
		_ports[_x, _y] = 0;
		
		//checando a porta de cima
		if(_y > 0 && _grid[_x,_y - 1] != TIPO_SALA.vazio)			 _ports[_x, _y] += PORTA_C;
		
		//checando a porta da direita
		if(_x < GRID_W-1 && _grid[_x + 1,_y] != TIPO_SALA.vazio)	 _ports[_x, _y] += PORTA_D;
		
		//checando a de baixo
		if(_y < GRID_H-1 && _grid[_x,_y + 1] != TIPO_SALA.vazio)	 _ports[_x, _y] += PORTA_B;
		
		//checando a da esquerda
		if(_x > 0 && _grid[_x - 1,_y] != TIPO_SALA.vazio)			 _ports[_x, _y] += PORTA_E;
		
	}
	
	
	return _ports;
	
}


//funcao pora desenhar o kapa nessa caralha
function drawn_map(_grid, _ports)
{
	for(var i = 0;i< GRID_W;i++)
	{
		draw_line(i * SIZE,0,i*SIZE,GRID_H * SIZE);
	}
	
	for(var j = 0;j< GRID_H;j++)
	{
		draw_line(0,j * SIZE,GRID_W * SIZE,j*SIZE);
	}
	
	//desenhando salas
	
	for(var i = 0;i< GRID_W;i++)
	{
		for(var j = 0;j< GRID_H;j++)
		{
			var _salaAtual = _grid[i,j];
			
			//cvar de posicitonsssss
			
			var _x1		= i * SIZE;
			var _y1		= j * SIZE;
			var _x2		= _x1 + SIZE;
			var _y2		= _y1 + SIZE;
			var _cx		= i*SIZE + SIZE/2;
			var _cy		= j*SIZE + SIZE/2;
			var _txt	= "N";
			var _cor	= c_white;
			
			//se a sala atual n esta vazia, eu desenho ela
			if(_salaAtual == TIPO_SALA.vazio)
			{
				draw_set_colour(c_black);
				draw_rectangle(_x1,_y1,_x2,_y2,false);
			}
			
			if(_salaAtual != TIPO_SALA.vazio)
			{
				
				
				//Ajustando o texto com base na sala atual
				switch(_salaAtual)
				{
					case TIPO_SALA.boss		: _txt = "B"; _cor = c_red; break;
					case TIPO_SALA.inicio	: _txt = "I"; _cor = c_aqua; break;
					case TIPO_SALA.tesouro	: _txt = "T"; _cor = c_yellow; break;
				}
				
				//cor de fundo
				draw_set_colour(_cor);
				draw_rectangle(_x1,_y1,_x2,_y2,false);
				//bordas
				draw_set_colour(c_black);
				draw_rectangle(_x1,_y1,_x2,_y2,true);
				
				
				//desenhando o texto do tipo de sala
				draw_set_halign(1);
				draw_set_valign(1);
				//draw_text(_cx,_cy,_txt)
				
				
				//desenhando as portas
				//pegando a porta atual
				var _port = _ports[i,j];
				
				//desenhando a quantidade de portas
				draw_text(_cx,_cy,_port);
				draw_set_halign(-1);
				draw_set_valign(-1);
				draw_set_colour(-1);
			}
		}
	}
	
	
}





















#macro SIZE 64

#macro GRID_W 16
#macro GRID_H 20

// Identificação de portas (cálculo binário)
#macro PORTA_C 1
#macro PORTA_D 2
#macro PORTA_B 4
#macro PORTA_E 8

// CRIANDO LISTA DE TIPOS DE SALAS
enum TIPO_SALA
{
	vazio,
	normal,
	inicio,
	boss,
	tesouro
}


// criando a grid
function create_grid(level)
{
	var _grid = [];
	
	// Limpando a grid inteira com vazio
	for (var i = 0; i < GRID_W; i++)
	{
		for (var j = 0; j < GRID_H; j++)
		{
			_grid[i, j] = TIPO_SALA.vazio;
		}
	}
	
	var _presets = presets(level);
	
	// Chama a função create_rooms passando a grid vazia e os presets sorteáveis
	var _dados = create_rooms(_grid, _presets);
	
	return _dados;
}

// preenchendo as salas com o presset la
function create_rooms(_grid, _level)
{
	// 1. Pegando os presets do nível atual e sorteando um
	var _presets = presets(_level);
	var _indice = irandom(array_length(_presets) - 1);
	var _mapaEscolhido = _presets[_indice];
	
	// 2. Criando e limpando a grid de IDs com -1
	var _gridIds = [];
	for (var i = 0; i < GRID_W; i++)
	{
		for (var j = 0; j < GRID_H; j++)
		{
			_gridIds[i, j] = -1;
		}
	}
	
	var _listaSalas = [];
	
	// 3. Calculando o offset para centralizar o preset na grid
	var _alt  = array_length(_mapaEscolhido.tipos);
	var _larg = array_length(_mapaEscolhido.tipos[0]);
	var _offsetX = (GRID_W - _larg) div 2;
	var _offsetY = (GRID_H - _alt) div 2;
	
	// 4. Preenchendo a _grid, a _gridIds e a _listaSalas
	for (var _y = 0; _y < _alt; _y++)
	{
		for (var _x = 0; _x < _larg; _x++)
		{
			var _tipo = _mapaEscolhido.tipos[_y][_x];
			var _id   = _mapaEscolhido.ids[_y][_x];
			
			var _gx = _x + _offsetX;
			var _gy = _y + _offsetY;
			
			// Salvando o tipo na grid principal
			_grid[_gx, _gy] = _tipo;
			
			// Se não for vazia, salva o ID na grid de IDs e adiciona na lista
			if (_tipo != TIPO_SALA.vazio)
			{
				_gridIds[_gx, _gy] = _id;
				
				var _sala = {
					x  : _gx,
					y  : _gy,
					id : _id
				};
				
				array_push(_listaSalas, _sala);
			}
		}
	}
	
	// 5. Opcional: definindo a primeira sala como início e a última como boss
	var _qntdSalas = array_length(_listaSalas);
	if (_qntdSalas >= 2)
	{
		var _inicio = _listaSalas[0];
		var _boss   = _listaSalas[_qntdSalas - 1];
		_grid[_inicio.x, _inicio.y] = TIPO_SALA.inicio;
		_grid[_boss.x, _boss.y]     = TIPO_SALA.boss;
	}
	
	// 6. Devolvendo os dados completos (incluindo os IDs)
	var _dados = 
	{
		grid  : _grid,
		ids   : _gridIds,
		lista : _listaSalas
	};
	
	return _dados;
}

// FUNÇÃO PRA DETECTAR PORTAS LOGICA BINARIA
function detect_ports(_grid, _gridIds, _listaSalas)
{
	var _ports = [];
	var _qntdSalas = array_length(_listaSalas);
	
	for (var i = 0; i < GRID_W; i++)
	{
		for (var j = 0; j < GRID_H; j++)
		{
			_ports[i, j] = 0;
		}
	}
	
	for (var i = 0; i < _qntdSalas; i++)
	{
		var _atual = _listaSalas[i];
		var _x  = _atual.x;
		var _y  = _atual.y;
		var _id = _atual.id;
		
		// Cima
		if (_y > 0 && _grid[_x, _y - 1] != TIPO_SALA.vazio && _gridIds[_x, _y - 1] != _id)
			_ports[_x, _y] += PORTA_C;
		
		// Direita
		if (_x < GRID_W - 1 && _grid[_x + 1, _y] != TIPO_SALA.vazio && _gridIds[_x + 1, _y] != _id)
			_ports[_x, _y] += PORTA_D;
		
		// Baixo
		if (_y < GRID_H - 1 && _grid[_x, _y + 1] != TIPO_SALA.vazio && _gridIds[_x, _y + 1] != _id)
			_ports[_x, _y] += PORTA_B;
		
		// Esquerda
		if (_x > 0 && _grid[_x - 1, _y] != TIPO_SALA.vazio && _gridIds[_x - 1, _y] != _id)
			_ports[_x, _y] += PORTA_E;
	}
	
	return _ports;
}

//funcao pra desenhar o  mapa
function drawn_map(_grid, _gridIds, _ports)
{
	for (var i = 0; i < GRID_W; i++)
	{
		draw_line(i * SIZE, 0, i * SIZE, GRID_H * SIZE);
	}
	
	for (var j = 0; j < GRID_H; j++)
	{
		draw_line(0, j * SIZE, GRID_W * SIZE, j * SIZE);
	}
	
	for (var i = 0; i < GRID_W; i++)
	{
		for (var j = 0; j < GRID_H; j++)
		{
			var _salaAtual = _grid[i, j];
			
			var _x1 = i * SIZE;
			var _y1 = j * SIZE;
			var _x2 = _x1 + SIZE;
			var _y2 = _y1 + SIZE;
			var _cx = i * SIZE + SIZE / 2;
			var _cy = j * SIZE + SIZE / 2;
			var _cor = c_white;
			
			if (_salaAtual == TIPO_SALA.vazio)
			{
				draw_set_colour(c_black);
				draw_rectangle(_x1, _y1, _x2, _y2, false);
			}
			else
			{
				var _id = _gridIds[i, j];
				
				switch(_salaAtual)
				{
					case TIPO_SALA.boss:    _cor = c_red;    break;
					case TIPO_SALA.inicio:  _cor = c_aqua;   break;
					case TIPO_SALA.tesouro: _cor = c_yellow; break;
				}
				
				// Cor de fundo
				draw_set_colour(_cor);
				draw_rectangle(_x1, _y1, _x2, _y2, false);
				
				// Bordas apenas onde o vizinho tem ID diferente
				draw_set_colour(c_black);
				// Cima
				if (j == 0 || _gridIds[i, j - 1] != _id)
					draw_line(_x1, _y1, _x2, _y1);
				// Baixo
				if (j == GRID_H - 1 || _gridIds[i, j + 1] != _id)
					draw_line(_x1, _y2, _x2, _y2);
				// Esquerda
				if (i == 0 || _gridIds[i - 1, j] != _id)
					draw_line(_x1, _y1, _x1, _y2);
				// Direita
				if (i == GRID_W - 1 || _gridIds[i + 1, j] != _id)
					draw_line(_x2, _y1, _x2, _y2);
				
				// Texto: mostra o valor das portas (ou troque por string(_id) para testar os IDs)
				draw_set_halign(1);
				draw_set_valign(1);
				draw_text(_cx, _cy, _ports[i, j]);
				
				draw_set_halign(-1);
				draw_set_valign(-1);
				draw_set_colour(-1);
			}
		}
	}
}
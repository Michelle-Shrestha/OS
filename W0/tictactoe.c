#include <stdio.h>

void display_board(int size, char board[size][size]){
    //printf("---------------");
    for (int i =0; i<size; i++)
    {
        for (int j=0; j<size; j++)
        {
            printf("[%c] ", board[i][j]);
        }
        printf("\n");
    }
}

void switch_player(char *curr_player)
{
    if (*curr_player == 'X')
    {
        *curr_player = 'O';
    }
    else
    {
        *curr_player = 'X';
    }
}

bool player_input(char *curr_player, int size, char board[size][size]);
bool game_condition(char *winner, int size, char board[size][size]);


int main()
{
    char board[3][3]= {
        { '_', '_', '_'},
        { '_', '_', '_'},
        { '_', '_', '_'}
    };

    
    int size = sizeof(board[0])/ sizeof(board[0][0]);
    char curr_player = 'O';
    char winner = ' ';
    bool game_running =  true;
    bool valid_move;
    
    display_board (size, board);
    printf("\n");

    while (game_running)
    {
        valid_move = player_input(&curr_player, size, board);
        
        display_board (size, board);
        printf("\n");
        if (valid_move)
        {
        
        game_running= game_condition(&winner, size, board);
        if (game_running)
            {
            switch_player(&curr_player);
            }
        }
    }
    if (winner == 'T')
    {
        printf("Its a tie!!!");
    }
    else if (winner!='_')
    {
        printf("%c Won the game!!!", winner);
    }    
    return 0; 
}



bool player_input(char *curr_player, int size, char board[size][size])
{
    int user_input;
    printf("Player %c enter your position: ", *curr_player);
    scanf("%d",&user_input);

    int row = (user_input-1)/size;
    int col = (user_input-1) % size;

    if (user_input < 1 || user_input >9)
    {
        printf("Invalid Input!!!\n");
        return false;
        
    }

    if (board[row][col]!= '_')
    {
        printf("Given position is already occupied!!!\n");
        return false;
    }
    else
    {
        board[row][col] = *curr_player;
        return true;
    }
}


bool game_condition(char *winner, int size, char board[size][size])
{
    for (int i =0; i<size; i++)
    {
    //for horizontal (row win)
        if(board[i][0]  == board[i][1] && board[i][0] == board[i][2] && board[i][0]!= '_')
        {
            *winner = board[i][0];
            return false;
        }
        
    // for vertical (cols win)
        if(board[0][i]==board[1][i] && board[0][i] == board[2][i] && board[0][i]!='_')
        {
            *winner = board[0][i];
            return false;
        }

        // right diag
        if (board[0][size-1] == board[1][size-2] && board[0][size-1] == board[2][size-3] && board[0][size-1] !='_')
        {
            *winner = board[0][size-1];
            return false;
        }

        // left diag
        if (board[0][0] == board[1][1] && board[0][0] == board[2][2] && board[0][0] !='_')
        {
            *winner = board[0][0];
            return false;
        }
    }
    
    int board_full = true;
    for (int i =0; i<size; i++)
        {
        for (int j =0; j<size; j++)
            {
                if(board[i][j]=='_')
                {
                    board_full = false;
                }
            }
    }
    if (board_full)
    {
        *winner = 'T';
        return false;
    }
    return true;
}


/*

        if (board[i][0] == '_')
        {
            continue;
        }   

{

    char board[3][3]{
        { '_', '_', '_' },
        { '_', '_', '_' },
        { '_', '_', '_' }
    };


    switch (user_input)
    {
    case '1':
        if(board[0][0] == '_')
        {
            board[0][0] = *curr_player;
        }
    case '2':
        if(board[0][1] == '_')
        {
            board[0][1] = *curr_player;
        }
    case '3':
        if(board[0][2] == '_')
        {
            board[0][2] = *curr_player;
        }
    case '4':
        if(board[1][0] == '_')
        {
            board[1][0] = *curr_player;
        }
    case '5':
        if(board[1][1] == '_')
        {
            board[1][1] = *curr_player;
        }
    case '6':
        if(board[1][2] == '_')
        {
            board[1][2] = *curr_player;
        }
    case '7':
        if(board[2][0] == '_')
        {
            board[2][0] = *curr_player;
        }
    case '8':
        if(board[2][1] == '_')
        {
            board[2][1] = *curr_player;
        }
    case '9':
        if(board[2][2] == '_')
        {
            board[2][2] = *curr_player;
        }
    
    default:
        printf("Invalid Input!!!\n");
    }
    
*/
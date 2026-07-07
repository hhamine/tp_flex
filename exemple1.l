chiffre [0-9]
lettre [a-z]|[A-Z]
%%
{lettre}({chiffre}|{lettre})* {
	printf("j'ai reconnu l'identifiant : %s de longueur %d\n", yytext, yyleng) ;
	}
({chiffre})+ {
	printf("j'ai reconnu un nombre\n") ; ECHO;
	}
%%
int main(int argc, char ** argv[]) {
	FILE *fp;
	if(argc!=2)
		exit(0);
	else{
		fp=fopen(argv[1],"r");
		yyin=fp;
	}
	yylex();
	return 1;
}

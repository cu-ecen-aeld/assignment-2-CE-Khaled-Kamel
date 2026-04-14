#include<stdio.h>
#include<syslog.h>

int main(int argc, char * argv[])
{
	int priority = LOG_USER; 

	if(argc != 3){
		priority |= LOG_ERR;
		syslog(priority, "ERROR: Expecting two parameters.\n"
	                         "Usage: %s <parameter1> <parameter2>\n"
        	                 "<parameter1>: full path to a file (including filename) on the filesystem.\n"
                	         "<parameter2>: text string which will be written within this file.", argv[0]);

		return 1;
	}

	FILE*f = fopen(argv[1],"w+");
	if(f == NULL){
		priority |= LOG_ERR;
                syslog(priority, "ERROR: could not open or create file: %s", argv[1]);

		return 1;
	}

	fprintf(f, "%s", argv[2]);
	fclose(f);

	priority |= LOG_DEBUG;
	syslog(priority, "Writing %s to %s", argv[2], argv[1]);

	return 0;
}

#include <stdio.h>
#include <stdlib.h>
#include <netdb.h>
#include <arpa/inet.h>
#include <string.h>
#include <netinet/in.h>

void display_hosts() {
    struct hostent *host;
    sethostent(1); 
    printf("\n--- Hosts Database ---\n");
    
    while ((host = gethostent()) != NULL) {
        printf("Host Name: %s\n", host->h_name);
        printf("Address Type: %s\n", (host->h_addrtype == AF_INET) ? "IPv4" : "IPv6");
        printf("Address Length: %d\n", host->h_length);
        
        for (char **addr = host->h_addr_list; *addr != NULL; addr++) {
            printf("Address: %s\n", inet_ntoa(*(struct in_addr *)*addr));
        }
        printf("\n");
    }
    endhostent(); 
}

void display_networks() {
    struct netent *net;
    setnetent(1);
    printf("\n--- Network Database ---\n");

    while ((net = getnetent()) != NULL) {
        printf("Network Name: %s\n", net->n_name);
        printf("Network Number: %u\n\n", net->n_net);
    }
    endnetent();
}

void display_protocols() {
    struct protoent *proto;
    setprotoent(1);
    printf("\n--- Protocols Database ---\n");

    while ((proto = getprotoent()) != NULL) {
        printf("Protocol Name: %s\n", proto->p_name);
        printf("Protocol Number: %d\n\n", proto->p_proto);
    }
    endprotoent();
}

void display_services() {
    struct servent *serv;
    setservent(1);
    printf("\n--- Services Database ---\n");

    while ((serv = getservent()) != NULL) {
        printf("Service Name: %s\n", serv->s_name);
        printf("Port: %d\n", ntohs(serv->s_port));
        printf("Protocol: %s\n\n", serv->s_proto);
    }
    endservent();
}

int main() {
    display_hosts();
    display_networks();
    display_protocols();
    display_services();
    return 0;
}

#include "../include/libasm.h"
#include <errno.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

static int *alloc_int(int v)
{
	int *p = malloc(sizeof(*p));
	if (p)
		*p = v;
	return p;
}

static int cmp_int_ptr(void *a, void *b)
{
	int ia = *(int *)a;
	int ib = *(int *)b;
	return (ia - ib);
}

static void free_int(void *p)
{
	free(p);
}

int main(void)
{
	char buf[64];
	char dst[64];

	printf("strlen: %zu\n", ft_strlen("hello"));
	printf("strcpy: %s\n", ft_strcpy(dst, "libasm"));
	printf("strcmp: %d %d\n", ft_strcmp("abc", "abd"), strcmp("abc", "abd"));

	errno = 0;
	ft_write(1, "write ok\n", 9);
	printf("write errno after success: %d\n", errno);

	errno = 0;
	ssize_t rr = ft_read(-1, buf, sizeof(buf));
	printf("read error ret=%zd errno=%d\n", rr, errno);

	char *dup = ft_strdup("duplicate me");
	printf("strdup: %s\n", dup);
	free(dup);

	printf("atoi_base(1011, 01) = %d\n", ft_atoi_base("1011", "01"));
	printf("atoi_base(\"  ---2a\", hex) = %d\n",
		ft_atoi_base("  ---2a", "0123456789abcdef"));

	t_list *head = NULL;
	ft_list_push_front(&head, alloc_int(3));
	ft_list_push_front(&head, alloc_int(1));
	ft_list_push_front(&head, alloc_int(2));
	printf("list_size after push_front: %d\n", ft_list_size(head));

	ft_list_sort(&head, cmp_int_ptr);
	printf("list sorted head value: %d\n", *(int *)head->data);

	int ref = 2;
	ft_list_remove_if(&head, &ref, cmp_int_ptr, free_int);
	printf("list_size after remove 2: %d\n", ft_list_size(head));

	while (head)
	{
		t_list *next = head->next;
		free(head->data);
		free(head);
		head = next;
	}
	return 0;
}

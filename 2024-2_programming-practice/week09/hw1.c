#include <stdio.h>
#include <stdlib.h>

typedef struct __node {
    int data;
    struct __node* left;
    struct __node* right;
} node;

node* insert_node(node* root, int data) {
    if (root == NULL) {
        root = (node*)malloc(sizeof(node));
        if (!root) {
            printf("Failed to create a node\n");
            return NULL;
        }
        root->data = data;
        root->left = root->right = NULL;
    } else if (data < root->data) {
        root->left = insert_node(root->left, data);
    } else if (data > root->data) {
        root->right = insert_node(root->right, data);
    }
    return root;
}

void free_tree(node* root) {
    if (root == NULL) {
        return;
    }
    free_tree(root->left);
    free_tree(root->right);
    free(root);
}

node* find_lca(node* root, int n1, int n2) {
    if (root == NULL) {
        return NULL;
    }
    if (root->data > n1 && root->data > n2) {
        return find_lca(root->left, n1, n2);
    }
    if (root->data < n1 && root->data < n2) {
        return find_lca(root->right, n1, n2);
    }
    return root;
}

int find_distance(node* root, int value) {
    if (root == NULL) {
        return -1;
    }
    if (root->data == value) {
        return 0;
    } else if (value < root->data) {
        int left_distance = find_distance(root->left, value);
        if (left_distance != -1) {
            return left_distance + 1;
        }
    } else {
        int right_distance = find_distance(root->right, value);
        if (right_distance != -1) {
            return right_distance + 1;
        }
    }
    return -1; 
}

int distance_between_nodes(node* root, int n1, int n2) {
    node* lca = find_lca(root, n1, n2);
    if (lca == NULL) {
        return -1; 
    }
    int d1 = find_distance(lca, n1);
    int d2 = find_distance(lca, n2);
    if (d1 == -1 || d2 == -1) {
        return -1; 
    }
    return d1 + d2;
}

int main() {
    int n;
    printf("Number of nodes in the tree: ");
    scanf("%d", &n);

    node* root = NULL;
    printf("Node values:\n");
    for (int i = 0; i < n; i++) {
        int value;
        scanf("%d", &value);
        root = insert_node(root, value);
    }

    int n1, n2;
    printf("Enter two node values to find distance: ");
    scanf("%d %d", &n1, &n2);

    int distance = distance_between_nodes(root, n1, n2);
    if (distance != -1) {
        printf("%d\n", distance);
    } else {
        printf("-1");
    }

    free_tree(root);
    return 0;
}

#include <stdio.h>
#include <stdlib.h>
#include <limits.h>

typedef struct __node {
    int data;
    struct __node* left;
    struct __node* right;
} node;

typedef struct __queue_node {
    node* tree_node;
    int level;
    struct __queue_node* next;
} queue_node;

typedef struct __queue {
    queue_node* front;
    queue_node* rear;
} queue;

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

queue* create_queue() {
    queue* q = (queue*)malloc(sizeof(queue));
    q->front = q->rear = NULL;
    return q;
}

void enqueue(queue* q, node* tree_node, int level) {
    queue_node* temp = (queue_node*)malloc(sizeof(queue_node));
    temp->tree_node = tree_node;
    temp->level = level;
    temp->next = NULL;
    if (q->rear == NULL) {
        q->front = q->rear = temp;
        return;
    }
    q->rear->next = temp;
    q->rear = temp;
}

queue_node* dequeue(queue* q) {
    if (q->front == NULL) {
        return NULL;
    }
    queue_node* temp = q->front;
    q->front = q->front->next;
    if (q->front == NULL) {
        q->rear = NULL;
    }
    return temp;
}

int is_queue_empty(queue* q) {
    return q->front == NULL;
}

void find_min_max_at_each_depth(node* root) {
    if (root == NULL) {
        return;
    }

    queue* q = create_queue();
    enqueue(q, root, 0);

    int current_level = 0;
    int min_value = INT_MAX;
    int max_value = INT_MIN;

    while (!is_queue_empty(q)) {
        queue_node* qn = dequeue(q);
        node* current_node = qn->tree_node;
        int level = qn->level;
        free(qn);

        if (level != current_level) {
            printf("%d %d %d\n", current_level, min_value, max_value);
            current_level = level;
            min_value = INT_MAX;
            max_value = INT_MIN;
        }

        if (current_node->data < min_value) {
            min_value = current_node->data;
        }
        if (current_node->data > max_value) {
            max_value = current_node->data;
        }

        if (current_node->left) {
            enqueue(q, current_node->left, level + 1);
        }
        if (current_node->right) {
            enqueue(q, current_node->right, level + 1);
        }
    }

    printf("%d %d %d\n", current_level, min_value, max_value);
    free(q);
}

int main() {
    int n;
    printf("Enter the number of nodes in the tree: ");
    scanf("%d", &n);

    node* root = NULL;
    printf("Enter the node values:\n");
    for (int i = 0; i < n; i++) {
        int value;
        scanf("%d", &value);
        root = insert_node(root, value);
    }

    printf("Tree depth, minimum and maximum value at each depth:\n");
    find_min_max_at_each_depth(root);

    free_tree(root);
    return 0;
}

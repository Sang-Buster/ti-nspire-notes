#include <stdio.h>
#include <libnspire/nspire.h>

static void list_path(nspire_handle_t *h, const char *path) {
  struct nspire_dir_info *info = NULL;
  int err = nspire_dirlist(h, path, &info);
  printf("== listing '%s' ==\n", path);
  if (err) {
    printf("  error: %s\n", nspire_strerror(err));
    return;
  }
  for (unsigned long i = 0; i < info->num; i++) {
    printf("  [%s] %s (%lu)\n",
           info->items[i].type == NSPIRE_DIR ? "DIR" : "FILE",
           info->items[i].name,
           info->items[i].size);
  }
  nspire_dirlist_free(info);
}

int main(void) {
  nspire_handle_t *h = NULL;
  int err = nspire_init(&h);
  if (err) { fprintf(stderr, "init: %s\n", nspire_strerror(err)); return 1; }
  const char *paths[] = {"/", "/documents", "/Documents", "documents", NULL};
  for (int i = 0; paths[i]; i++) list_path(h, paths[i]);
  nspire_free(h);
  return 0;
}

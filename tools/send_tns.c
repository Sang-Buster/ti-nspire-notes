/* Minimal TI-Nspire file sender using libnspire */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <libnspire/nspire.h>

static void *read_file(const char *path, size_t *out_size) {
  FILE *f = fopen(path, "rb");
  if (!f) {
    perror(path);
    return NULL;
  }
  if (fseek(f, 0, SEEK_END) != 0) {
    perror("fseek");
    fclose(f);
    return NULL;
  }
  long sz = ftell(f);
  if (sz < 0) {
    perror("ftell");
    fclose(f);
    return NULL;
  }
  rewind(f);
  void *buf = malloc((size_t)sz);
  if (!buf) {
    fclose(f);
    fprintf(stderr, "oom\n");
    return NULL;
  }
  if (fread(buf, 1, (size_t)sz, f) != (size_t)sz) {
    perror("fread");
    free(buf);
    fclose(f);
    return NULL;
  }
  fclose(f);
  *out_size = (size_t)sz;
  return buf;
}

int main(int argc, char **argv) {
  const char *local = NULL;
  const char *remote = "/MA506_PracticeSet5_Key.tns";

  if (argc < 2 || argc > 3) {
    fprintf(stderr, "Usage: %s local.tns [remote_path]\n", argv[0]);
    fprintf(stderr, "Default remote: %s\n", remote);
    return 1;
  }
  local = argv[1];
  if (argc == 3)
    remote = argv[2];

  size_t size = 0;
  void *data = read_file(local, &size);
  if (!data)
    return 2;

  nspire_handle_t *h = NULL;
  int err = nspire_init(&h);
  if (err) {
    fprintf(stderr, "nspire_init: %s\n", nspire_strerror(err));
    free(data);
    return 3;
  }

  printf("Connected. Sending %zu bytes -> %s\n", size, remote);
  err = nspire_file_write(h, remote, data, size);
  if (err) {
    fprintf(stderr, "nspire_file_write: %s\n", nspire_strerror(err));
    nspire_free(h);
    free(data);
    return 4;
  }

  printf("Transfer OK.\n");
  nspire_free(h);
  free(data);
  return 0;
}

/* SPDX-License-Identifier: GPL-2.0-only */
/* Publish descriptors only after all legacy outputs have been copied.
 * Never close an already published descriptor by number: another thread could
 * close/reuse it. Borrowed memory-region descriptors are never recorded here.
 */
static void smci_pending_finish(struct smci_pending_handles *p, bool commit)
{
	unsigned int i;
	if (!p || (!p->nr_fds && !p->nr_cbrefs))
		return;
	for (i=0; i<p->nr_fds; i++) {
		if (commit)
			fd_install(p->fd[i], p->file[i]);
		else {
			put_unused_fd(p->fd[i]);
			fput(p->file[i]);
		}
	}
	if (!commit)
		release_tzhandles(p->cbref, p->nr_cbrefs);
	p->nr_fds=0; p->nr_cbrefs=0;
}

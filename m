Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514938;
	b=3sG+gjMQLVjszD2Q2cVc5qKDdhlR87upvRuzGXZrqSnipoFV5mVcsL0CXHqyUYIue6oE
	 BkGcoO+0Oh7jyBG+Jdh2EDxKGNH4Qg0uXgZZonDrWQ/dptkwRDF+hjKwJVDpr9aezaE/t
	 szdcSr8on1ouTjZhKEuMZ7dYVqLO/Qcv1vpZkyBKBBaoImQqwLBiYOzd6UkgN5htirq0n
	 86NRajUJchzv/UOoyz006WJ9/AeZFsMc1CFSmsS9+EH+P/Yc6OTLz5LlmIZwQQrdvnZcW
	 I0O4v9TxyNWUQyG5CvJEDCM5lMi3SaHqBH5cBwCiUBz+Ea/EWAePbemSNIhXjMP3hkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514938;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=G0SP9AajfpqrfCsn0Gu84PgOMaJEXuicpdnAcoMJZa0=;
	b=AscZx2eT1DsxUJCKHKEK+CC1wDS0ehRbrNn8hEpdK/c+jIUCDwP/3Zv8ydd9mVmQ6Ch5
	 dKBvD/nM2ftvGLhc4MIyqpaXZWTC+JgSQHskghHqSCJZz9HL8EeQfCFucn8SbqmWxmOIU
	 iWwhIv+tPfbO+Wj2jlfGWn0tAgQMfm2pEXkDNdwlOWc1aS93qMBHXcwVBCtjqWONs057u
	 4ODCv+VLk+OIC4DUInfLIlesx43cJAfzawEw6n0ywhbj8/D49etQHBIhbQ4tsgvPWNgTG
	 JYr8dDct/kbXkRk2ZrbohF5XQLGB43P0eRlZ3teym24MDEpMMo5AcvjeevUOfofnBhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jqBAOX7f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB77606A69E
	for <linux-nfs@vger.kernel.org>; Thu, 17 Dec 2026 13:42:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jqBAOX7f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D3E31F01567;
	Thu, 17 Dec 2026 13:42:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514937;
	bh=G0SP9AajfpqrfCsn0Gu84PgOMaJEXuicpdnAcoMJZa0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=jqBAOX7fRX3CswqrI+k9hLwLxTKufksyZLpfTRC+GOHINYvS/Vh8vHigUzWTwmHhI
	 P5yZyqtGXCXRS5XjdhYn6ZXD9l8bfVCogyjA92wOJIjOawnLvyTdSJeywIfgKzgCAh
	 VctgjfJB4O64qs/nMsX6d3unmxIE3p4UPDQ24k0Zy5YV085XvkzJG9RvpgmUpyKBSD
	 gcntUfndBCEimrPpRH8L6CRC/RIh09REq/TJCawZfk2nifmCdCwTIfr/pM0Mk+z+lE
	 Zs7HyljyRgVgpKIKWMRMFAA0N4NoahLhhNbIF/D1/rliE34Pr0foY5GNQrg2cmLYo3
	 gCrva2QXh1+4A==
From: Jeff Layton <jlayton@kernel.org>
Date: Thu, 17 Dec 2026 08:41:57 -0500
Subject: [PATCH v6 1/5] NFSD: let a LOCALIO open name the client whose
 delegations it spares
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-localio-deleg-v6-1-9369b83d24eb@kernel.org>
References: <20261217-localio-deleg-v6-0-9369b83d24eb@kernel.org>
In-Reply-To: <20261217-localio-deleg-v6-0-9369b83d24eb@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Trond Myklebust <trondmy@kernel.org>, 
 Anna Schumaker <anna@kernel.org>, Mike Snitzer <snitzer@kernel.org>
Cc: linux-nfs@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
 Anna Schumaker <anna.schumaker@hammerspace.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=15074; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=PwzFPmXUYB8DWPXXUBWWdHEixT4B4EouwGekXI0GlSE=;
 b=kA0DAAoBAA5oQRlWghUByyZiAGsj5ragnFSCoH7JafSDO/gAGY1Ad7XLywd4ala5BA7xQxspF
 IkCMwQAAQoAHRYhBEvA17JEcbKhhOr10wAOaEEZVoIVBQJrI+a2AAoJEAAOaEEZVoIVhtEP/20/
 B5P/hb89AurRNaaT7VqrG8wyUaT3QLoOnSvmYx8/5tlD6zrsGmPsxeGSPDCAnJBa4aLh/HqmmlB
 GPsixLV2rABZMXRcRU2/JcB2IGULl3XvgajHzH+i6JEoi4VoR/n3sipT9yHVj1lP21od3PrySDH
 KCPI9KtMWhQByi8/jXYYxHDC5jx5XTcVFCwQceVRy9g9CDosINQz9lfxVPTquKSeStw2auXY9Ub
 5vBTslwzXIAqTfo9TCgG9zbm+cr3s7fcL+MMsgZzQDd9GURrClF0FlSyUGLcZSGlyVxTRLVzir9
 upQmRpTzTlqX5kLd8x+1tpa7yG9Jxht0UJB6GSD2GuspM+Gx1MwCvdjl6pnElzOTrlGHMiLlFc/
 GXhHpCphFgzfzg74wqHau/x07nlpJlcj1I9yaSasNvnHNfUyzcdchLhhQXf79nrk2sAdep8HIYr
 Lp7eJaYhnVkTyFry4qIYh4TEivu5iBQmVFGqqa+wo5LLqz8cF4nMWSro8OegA2IEJ+XMo/HgV7e
 9QbeWAUry4s5xB5TyweADDvMV28AsnxQ/9lnIFnwV4ZpUatCBfydoWFzLvFuFybWaI5aeLOQhLy
 u1eF6rW2cmvY4vOmWHIPNVdh+lMOvJjBIsElSuaAUgvnyI3V/bFJikWGI5aM6LNtqkwQYpV8GvN
 0MKC2
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

Opening a file for LOCALIO breaks leases like any other nfsd open, but
it runs in the NFS client's task, not in an nfsd thread.
nfsd_breaker_owns_lease() identifies the breaker through the svc_rqst
of the current nfsd thread, finds none, and treats the client's own
delegation as a conflict. So the client's first LOCALIO read or write
recalls its own delegation:

  nfsd_cb_recall <- nfsd_break_deleg_cb <- __break_lease
    <- nfsd_file_do_acquire <- nfsd_file_acquire_local
    <- nfsd_open_local_fh <- nfs_open_local_fh <- nfs_local_open_fh

The open fails with NFS4ERR_DELAY, that I/O goes over the wire, and the
client returns the delegation. A LOCALIO client never keeps a write
delegation past its first I/O. When the open misses the nfsd_file
cache, do_dentry_open() breaks leases again, and since that break can
block, the open would also wait for the recall to complete.

Let the caller of nfsd_open_local_fh() pass the NFSv4 client ID of the
client whose open state covers the I/O. While nfsd opens the file, it
records that client ID and the server's network namespace against the
current task, in a hash keyed by task. nfsd_breaker_owns_lease() looks
for the task's record before it looks at the svc_rqst of an nfsd
thread, and compares it with the client holding the delegation. This
covers nfsd's own lease break and the one in do_dentry_open(). Other
clients' delegations are still recalled, and so is every delegation
when the client ID is 0 or doesn't name the client holding it. The hash
is written on every LOCALIO nfsd_file cache miss, so it gets cachelines
of its own.

LOCALIO opens can nest: reclaim during nfsd_file_acquire_local() can
write back NFS pages and do another LOCALIO open in the same task, for
no client ID or for a client of another server. The nested open must
not spare the outer open's client. So every LOCALIO open is recorded,
even with a client ID of 0, the newest record of a task is the one
found, and the hash is not per network namespace.

An nfsd thread can do LOCALIO opens too, when it re-exports an NFS mount
of a local server and reads from or flushes it. Such an open isn't for
the client of the request being served, and since its record is found
first, it overrides that client, even with a client ID of 0. The record
goes in the hash, not in the thread's svc_rqst or rq_private: reclaim
can do a LOCALIO open in an nfsd thread before nfsd() has set up
rq_private, or after svc_exit_thread() has freed the svc_rqst.

The client itself isn't looked up or pinned. nfsd shutdown destroys
clients and frees the client tables without waiting for LOCALIO opens
in progress, and the delegation being broken pins its client anyway.

The client ID can't be inferred from the LOCALIO handshake: the I/O may
come from an NFSv3 nfs_client, as with flexfiles data servers, while the
delegation belongs to the NFSv4 client of the metadata server.

Nothing passes a client ID yet, so LOCALIO opens still recall their
client's own delegations; the NFS client changes that follow fix that.

Acked-by: Anna Schumaker <anna.schumaker@hammerspace.com>
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs_common/nfslocalio.c |   2 +-
 fs/nfsd/localio.c          |  12 +++-
 fs/nfsd/nfs4state.c        | 139 +++++++++++++++++++++++++++++++++++++++++++++
 fs/nfsd/state.h            |  27 +++++++++
 include/linux/nfslocalio.h |   4 +-
 5 files changed, 180 insertions(+), 4 deletions(-)

diff --git a/fs/nfs_common/nfslocalio.c b/fs/nfs_common/nfslocalio.c
index b2b8d7c3d93e..e77e42c2d567 100644
--- a/fs/nfs_common/nfslocalio.c
+++ b/fs/nfs_common/nfslocalio.c
@@ -365,7 +365,7 @@ struct nfsd_file *nfs_open_local_fh(nfs_uuid_t *uuid,
 	rcu_read_unlock();
 	/* We have an implied reference to net thanks to nfsd_net_try_get */
 	localio = nfs_to->nfsd_open_local_fh(net, dom, rpc_clnt, cred,
-					     nfs_fh, pnf, fmode);
+					     nfs_fh, pnf, fmode, 0);
 	if (!IS_ERR(localio) && nfs_uuid_add_file(uuid, nfl) < 0) {
 		/*
 		 * Delete the cached file when racing with nfs_uuid_put().
diff --git a/fs/nfsd/localio.c b/fs/nfsd/localio.c
index 33b56d1b3f44..4630b14e7089 100644
--- a/fs/nfsd/localio.c
+++ b/fs/nfsd/localio.c
@@ -21,6 +21,7 @@
 #include "netns.h"
 #include "filecache.h"
 #include "cache.h"
+#include "state.h"
 
 /**
  * nfsd_open_local_fh - lookup a local filehandle @nfs_fh and map to nfsd_file
@@ -32,6 +33,8 @@
  * @nfs_fh: filehandle to lookup
  * @pnf: place to find the nfsd_file, or store it if it was non-NULL
  * @fmode: fmode_t to use for open
+ * @clientid: NFSv4 client ID of the NFS client whose open state covers the
+ *	I/O, or 0. Its delegations aren't recalled by this open.
  *
  * This function maps a local fh to a path on a local filesystem.
  * This is useful when the nfs client has the local server mounted - it can
@@ -45,9 +48,10 @@ static struct nfsd_file *
 nfsd_open_local_fh(struct net *net, struct auth_domain *dom,
 		   struct rpc_clnt *rpc_clnt, const struct cred *cred,
 		   const struct nfs_fh *nfs_fh, struct nfsd_file __rcu **pnf,
-		   const fmode_t fmode)
+		   const fmode_t fmode, u64 clientid)
 {
 	int mayflags = NFSD_MAY_LOCALIO;
+	struct nfsd_localio_breaker breaker;
 	struct svc_cred rq_cred;
 	struct svc_fh fh;
 	struct nfsd_file *localio;
@@ -77,8 +81,14 @@ nfsd_open_local_fh(struct net *net, struct auth_domain *dom,
 
 	svcauth_map_clnt_to_svc_cred_local(rpc_clnt, cred, &rq_cred);
 
+	/*
+	 * Opening the file breaks leases, both in nfsd and in the VFS, from
+	 * this task. Tell nfsd_breaker_owns_lease() which client that is.
+	 */
+	nfsd4_localio_breaker_begin(net, clientid, &breaker);
 	beres = nfsd_file_acquire_local(net, &rq_cred, dom,
 					&fh, mayflags, &localio);
+	nfsd4_localio_breaker_end(&breaker);
 	if (beres)
 		localio = ERR_PTR(nfs_stat_to_errno(be32_to_cpu(beres)));
 
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 63013becb077..9a3642d8fd2f 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -42,6 +42,7 @@
 #include <linux/sunrpc/svcauth_gss.h>
 #include <linux/sunrpc/addr.h>
 #include <linux/jhash.h>
+#include <linux/hash.h>
 #include <linux/string_helpers.h>
 #include <linux/fsnotify.h>
 #include <linux/rhashtable.h>
@@ -4362,6 +4363,136 @@ find_confirmed_client(clientid_t *clid, bool sessions, struct nfsd_net *nn)
 	return find_client_in_id_table(tbl, clid, sessions);
 }
 
+#if IS_ENABLED(CONFIG_NFS_LOCALIO)
+/* Buckets in the hash of LOCALIO opens in progress, as a power of 2 */
+#define NFSD4_LOCALIO_BREAKER_HASH_BITS	6
+
+/*
+ * LOCALIO opens in progress, hashed by task: struct nfsd_localio_breaker.
+ * It's not per net, since an open nested in another one may be for another
+ * server and must still hide the outer one. Written on each LOCALIO
+ * nfsd_file cache miss, so kept on cachelines of its own.
+ */
+static struct hlist_bl_head
+nfsd4_localio_breakers[1 << NFSD4_LOCALIO_BREAKER_HASH_BITS]
+	__cacheline_aligned_in_smp;
+
+/* Bucket of the LOCALIO breaker hash that the current task's records are in */
+static struct hlist_bl_head *nfsd4_localio_breaker_head(void)
+{
+	return &nfsd4_localio_breakers[hash_ptr(current,
+						NFSD4_LOCALIO_BREAKER_HASH_BITS)];
+}
+
+/**
+ * nfsd4_localio_breaker_begin - say which client a LOCALIO open is for
+ * @net: network namespace of the server
+ * @clientid: client ID as the NFS client decoded it, as a big-endian hyper,
+ *	or 0 for none
+ * @b: record to fill in, valid until nfsd4_localio_breaker_end()
+ *
+ * The NFS client passes the client ID that SETCLIENTID or EXCHANGE_ID gave
+ * it. Until nfsd4_localio_breaker_end(), lease breaks from the current task
+ * spare that client's delegations, as they would for its own requests. An
+ * ID that names no client of @net spares nothing.
+ *
+ * @b goes in a hash keyed by task. An nfsd thread can also open files for
+ * LOCALIO, when it re-exports an NFS mount of a local server. Then @b
+ * overrides the client of the request being served, even when @clientid
+ * is 0, since the open is not for that client. That record goes in the
+ * hash too, not in the thread's svc_rqst: reclaim can do a LOCALIO open
+ * in an nfsd thread before nfsd() sets up rq_private, or after
+ * svc_exit_thread() has freed the svc_rqst.
+ *
+ * Reclaim during a LOCALIO open can write back NFS pages and do another
+ * LOCALIO open in the same task. @b overrides any record that the current
+ * task already has until nfsd4_localio_breaker_end(), even when @clientid
+ * is 0, since the nested open is not for the outer open's client either.
+ *
+ * Only the ID is recorded. The client isn't looked up or pinned: nfsd
+ * shutdown destroys clients while LOCALIO opens may still be in progress.
+ * A delegation pins its client, so nfsd_breaker_owns_lease() compares the
+ * ID with the client of the delegation being broken instead.
+ */
+void nfsd4_localio_breaker_begin(struct net *net, u64 clientid,
+				 struct nfsd_localio_breaker *b)
+{
+	__be64 raw = cpu_to_be64(clientid);
+	struct hlist_bl_head *head;
+
+	BUILD_BUG_ON(sizeof(b->clid) != sizeof(raw));
+	/* The clientid4 goes on the wire as the raw bytes of a clientid_t */
+	memcpy(&b->clid, &raw, sizeof(b->clid));
+	/* No client is in a NULL net: an ID of 0 matches no client */
+	b->net = clientid ? net : NULL;
+	b->task = current;
+
+	/* Added at the head, so found before any record it is nested in */
+	head = nfsd4_localio_breaker_head();
+	hlist_bl_lock(head);
+	hlist_bl_add_head(&b->node, head);
+	hlist_bl_unlock(head);
+}
+
+/**
+ * nfsd4_localio_breaker_end - end a nfsd4_localio_breaker_begin() section
+ * @b: record set up by nfsd4_localio_breaker_begin()
+ */
+void nfsd4_localio_breaker_end(struct nfsd_localio_breaker *b)
+{
+	struct hlist_bl_head *head = nfsd4_localio_breaker_head();
+
+	hlist_bl_lock(head);
+	hlist_bl_del(&b->node);
+	hlist_bl_unlock(head);
+}
+
+/*
+ * Innermost LOCALIO open in progress in the current task, or NULL. The
+ * record stays valid until the task ends it.
+ */
+static struct nfsd_localio_breaker *nfsd4_localio_breaker_find(void)
+{
+	struct hlist_bl_head *head = nfsd4_localio_breaker_head();
+	struct nfsd_localio_breaker *b, *found = NULL;
+	struct hlist_bl_node *pos;
+
+	/* The current task's own records, if any, were added by this task */
+	if (hlist_bl_empty(head))
+		return NULL;
+	hlist_bl_lock(head);
+	hlist_bl_for_each_entry(b, pos, head, node) {
+		if (b->task == current) {
+			found = b;
+			break;
+		}
+	}
+	hlist_bl_unlock(head);
+	return found;
+}
+
+/* Does LOCALIO open record @b spare delegation @dp from a lease break? */
+static bool nfsd4_localio_breaker_spares(struct nfsd_localio_breaker *b,
+					 struct nfs4_delegation *dp)
+{
+	struct nfs4_client *clp = dp->dl_stid.sc_client;
+
+	/* Client IDs are only unique within one server */
+	return b->net == clp->net && same_clid(&b->clid, &clp->cl_clientid);
+}
+#else
+static struct nfsd_localio_breaker *nfsd4_localio_breaker_find(void)
+{
+	return NULL;
+}
+
+static bool nfsd4_localio_breaker_spares(struct nfsd_localio_breaker *b,
+					 struct nfs4_delegation *dp)
+{
+	return false;
+}
+#endif
+
 static struct nfs4_client *
 find_unconfirmed_client(clientid_t *clid, bool sessions, struct nfsd_net *nn)
 {
@@ -6755,6 +6886,7 @@ static bool nfsd_breaker_owns_lease(struct file_lease *fl)
 {
 	struct nfs4_delegation *dl = fl->c.flc_owner;
 	struct nfsd_thread_local_info *ntli;
+	struct nfsd_localio_breaker *b;
 	struct svc_rqst *rqst;
 	struct nfs4_client *clp;
 
@@ -6762,6 +6894,13 @@ static bool nfsd_breaker_owns_lease(struct file_lease *fl)
 	if (fl->fl_lmops != &nfsd_lease_mng_ops)
 		return false;
 
+	/*
+	 * A LOCALIO open, even by an nfsd thread, isn't for the client of
+	 * the request being served, if any.
+	 */
+	b = nfsd4_localio_breaker_find();
+	if (b)
+		return nfsd4_localio_breaker_spares(b, dl);
 	rqst = nfsd_current_rqst();
 	if (!nfsd_v4client(rqst))
 		return false;
diff --git a/fs/nfsd/state.h b/fs/nfsd/state.h
index f2e3d41d5a3a..9b92f4f9510b 100644
--- a/fs/nfsd/state.h
+++ b/fs/nfsd/state.h
@@ -38,6 +38,7 @@
 
 #include <linux/filelock.h>
 #include <linux/idr.h>
+#include <linux/list_bl.h>
 #include <linux/refcount.h>
 #include <linux/sunrpc/svc_xprt.h>
 
@@ -1049,12 +1050,31 @@ static inline void get_nfs4_file(struct nfs4_file *fi)
 }
 struct nfsd_file *find_any_file(struct nfs4_file *f);
 
+/*
+ * A LOCALIO open runs in the NFS client's task, not in an nfsd thread, so
+ * the lease breaks it causes can't be tied to an NFSv4 client through the
+ * svc_rqst. This records which client the task is opening the file for.
+ * An nfsd thread that re-exports an NFS mount can do LOCALIO opens too;
+ * then the record overrides the client of the request being served.
+ * LOCALIO opens can nest, when reclaim during one does another; the
+ * innermost record is the one that counts.
+ */
+struct nfsd_localio_breaker {
+	struct hlist_bl_node	node;	/* in the hash by task */
+	struct task_struct	*task;
+	const struct net	*net;	/* NULL when for no client */
+	clientid_t		clid;
+};
+
 #ifdef CONFIG_NFSD_V4
 int nfsd4_revoke_states(struct nfsd_net *nn, struct super_block *sb);
 int nfsd4_revoke_export_states(struct nfsd_net *nn, const struct path *path);
 int nfsd4_cancel_copy_by_sb(struct net *net, struct super_block *sb);
 int nfsd_net_cb_init(struct nfsd_net *nn);
 void nfsd_net_cb_shutdown(struct nfsd_net *nn);
+void nfsd4_localio_breaker_begin(struct net *net, u64 clientid,
+				 struct nfsd_localio_breaker *b);
+void nfsd4_localio_breaker_end(struct nfsd_localio_breaker *b);
 void nfsd4_deleg_file_written(struct file *f);
 #else
 static inline int nfsd4_revoke_states(struct nfsd_net *nn, struct super_block *sb)
@@ -1077,6 +1097,13 @@ static inline int nfsd_net_cb_init(struct nfsd_net *nn)
 static inline void nfsd_net_cb_shutdown(struct nfsd_net *nn)
 {
 }
+static inline void nfsd4_localio_breaker_begin(struct net *net, u64 clientid,
+					       struct nfsd_localio_breaker *b)
+{
+}
+static inline void nfsd4_localio_breaker_end(struct nfsd_localio_breaker *b)
+{
+}
 static inline void nfsd4_deleg_file_written(struct file *f)
 {
 }
diff --git a/include/linux/nfslocalio.h b/include/linux/nfslocalio.h
index 914246e3f342..73bb60606251 100644
--- a/include/linux/nfslocalio.h
+++ b/include/linux/nfslocalio.h
@@ -77,8 +77,8 @@ struct nfsd_localio_operations {
 						struct rpc_clnt *,
 						const struct cred *,
 						const struct nfs_fh *,
-						struct nfsd_file __rcu **pnf,
-						const fmode_t);
+						struct nfsd_file __rcu **,
+						const fmode_t, u64);
 	struct net *(*nfsd_file_put_local)(struct nfsd_file __rcu **);
 	struct file *(*nfsd_file_file)(struct nfsd_file *);
 	void (*nfsd_file_dio_alignment)(struct nfsd_file *,

-- 
2.56.1


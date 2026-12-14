Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260407;
	b=mvUZYC1VHLV6jwE09MmlsWXL2BgIWIxKQjBPVndxXXIHDtrDWVJXjqq7yPz9ZJ32C+3Z
	 eYPZ1NmOnlHBxYa8eqR6lb5S7MIryuSup0jothuILlgbEZ33l8u3K8jK4IKS3QRQk6KNn
	 lK9pPCHUBtEJnFrG6UMOjykMbdecCSl8C8bfPEJfOwmZChtwJ/AdrnrVlfMuZmIP+QdOl
	 XNClcSV8iTj+LmxLtPlBzJeeNTd86c4KDU6yd6nPsg3fOrPLh/0+PX4SIhOhgOH7R5VkA
	 DSFWKRinVEXX+f8TLyH7cvR1vpQJtWzDBVW70Hxe9UbDQpPGVDoLYxsZAV0SgOdTzTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260407;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=RfGawX+ex5BmA43B54E0nrzijHFh0YAuk13+KghRq3s=;
	b=GrI/VAhV8RJDT/e9AIAQGlinJGO+oyvZPsIPaJ8AlXFs59p6lJmNUnqBvvFLpa021JF9
	 fV/qbFZXqDcxSJpmvaj51J9otP4F29s+fU8PRkgmNMOrRAQIifMEISE9PU+Uf/Umrm1Pc
	 aAdL3GVyrTPEWbLUamJv6Zrydb5SwdxvA/5eJAW7Qh9af3MTGzBuN035VwYj4efESgdHf
	 4dQrfGj/oeUD0W+g+DLv1W+ZjD7JzuXmZNP2Vk3Fyex/jBNyexSPZl2yoFu8I3Fjbzea1
	 Xt6pUU50VITd2KzspFO3E37uuvFGVqB8UWO62KMoH7BngtGpeuBkxxlnZN74n1cMfDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+fMb2oJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94BAE606A327
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 15:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+fMb2oJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49C191F01566;
	Mon, 14 Dec 2026 15:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797260407;
	bh=RfGawX+ex5BmA43B54E0nrzijHFh0YAuk13+KghRq3s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=F+fMb2oJ2sSvJ6ig2wAfmBK7vEve0ASXftwPqSsarbzPb5m05aBhVpsUqZTZUzR/0
	 SC6MiUckzCPm0PqI1WB4ZM5l4rgazjrhv0GjnexVrb3AgyPPGeitdb7JxWwoWniDQK
	 Bivs/vytchlkxVs6HA1VL5W+wgzw7KkMEzYAAH3bWL4C65QTJZnHWkfc06SwEJtLJ/
	 dd0OJbjW6Ttuq6qHe3qKxhKUnuKlcUiP3b3rXwKjcBpDK5Xuz4UyRHrUN96/ohf0ES
	 PZ09y6LpStjMNFbo6DjSMYKAlcBhkRRTwKf75I6IrH5ZWkzMUyqF+Q6Xwd5qjO6tx2
	 oy1ag1Ur49E/g==
From: Jeff Layton <jlayton@kernel.org>
Date: Mon, 14 Dec 2026 09:59:41 -0500
Subject: [PATCH v5 5/6] NFS: tell nfsd which client a LOCALIO open is for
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
Message-Id: <20261214-localio-deleg-v5-5-1c2fbc15ecdd@kernel.org>
References: <20261214-localio-deleg-v5-0-1c2fbc15ecdd@kernel.org>
In-Reply-To: <20261214-localio-deleg-v5-0-1c2fbc15ecdd@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Trond Myklebust <trondmy@kernel.org>, 
 Anna Schumaker <anna@kernel.org>, Mike Snitzer <snitzer@kernel.org>
Cc: linux-nfs@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
 Anna Schumaker <anna.schumaker@hammerspace.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=8400; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=b9qOXeLiTgdK5kYW5R2H/+qLwFTfhyX8g30Zq7MXW3s=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrIARuiudO6aw1g1akJVTF6viOSZhzm/VLRkX0F
 Zwz0VubfbmJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayAEbgAKCRAADmhBGVaC
 Fed0D/4ywCqaK+Hteg3myWg3mmwokz+GGj3DSIVYEid7V6rgmwa5sZo/hkoE/JLqw04XmlXxsYc
 HPfo5+Zf35mTwy1oMBf3NPpTgN+ZrDsJWgCu2Sb1U2VgSqvBBHx4bWoifHZBcbGddVNJ+U6YYPP
 ruETiDYYPrJ8CcaF1M9UQ0YNiGYGa1N73/y5HF/k2Bn6mgBJykvXj/WMH0p5qls6rRZJ5X0Rhwq
 6YtH3Xe6QPSu2uoQbRNTDpxh32YtbHrvMle+VFKI5J9MoqH2bttjiHCH1fS9JlIfmm6xrIjztVZ
 S9eiBTJaQiNH6lWyrJFm0ZsAlYETXzf7DXMyQNm+W5A7Fsy2oufILO6GWJ0eQRQ+UYfD6N2ayQA
 gXm46tS7Jb3jFNoeIo2DlWIFtkv3J7JCarm1RvG/rqul5aWDcYOyLotmpFDbrQLbhLY0aKuuFj/
 vH8PY1fTSgSR5q53M3HrFLVYWQMPV3C0kXTJVkBBhmi6y6svbMVXgWYfULkFgaxFQyBXqVHG3b7
 5iDjEfKG+LfgpjLgDAWU2inz2WQY9ww0HwLZeiI3/QtjnNU7V1gXkUI4jh2L+Gtiu6rvg2Ly7BB
 0na/0eeLe9QN3HxuHbNhIvg0pBz5VhN47wRAWLqa4DT7+8UsFdDDJ1wkKOJzW/NBA9Mje+eMtRl
 dt2Vft9AU0mZ8Vg==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

Pass nfsd the NFSv4 client ID of the client whose open state covers a
LOCALIO read, write or commit, so that opening the file doesn't recall
that client's own delegations. nfs_local_open_fh() gets a second client
argument for this. For ordinary I/O it is the client the I/O goes
through; for NFSv3 mounts it yields no client ID, and nothing changes.
nfs_open_local_fh() only passes the ID on if that client talks to the
nfsd instance it has pinned for the open, since client IDs are only
unique within a server.

flexfilelayout passes NULL for now.

Fixes: fa4983862e50 ("nfsd: add LOCALIO support")
Acked-by: Anna Schumaker <anna.schumaker@hammerspace.com>
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/flexfilelayout/flexfilelayout.c |  3 ++-
 fs/nfs/internal.h                      |  7 ++++---
 fs/nfs/localio.c                       | 22 ++++++++++++++--------
 fs/nfs/pagelist.c                      |  2 +-
 fs/nfs/write.c                         |  3 ++-
 fs/nfs_common/nfslocalio.c             | 13 +++++++++++--
 include/linux/nfslocalio.h             |  3 ++-
 7 files changed, 36 insertions(+), 17 deletions(-)

diff --git a/fs/nfs/flexfilelayout/flexfilelayout.c b/fs/nfs/flexfilelayout/flexfilelayout.c
index 5c289737366f..8ed5f96e9706 100644
--- a/fs/nfs/flexfilelayout/flexfilelayout.c
+++ b/fs/nfs/flexfilelayout/flexfilelayout.c
@@ -173,7 +173,8 @@ ff_local_open_fh(struct pnfs_layout_segment *lseg, u32 ds_idx, u32 dss_id,
 #if IS_ENABLED(CONFIG_NFS_LOCALIO)
 	struct nfs4_ff_layout_mirror *mirror = FF_LAYOUT_COMP(lseg, ds_idx);
 
-	return nfs_local_open_fh(clp, cred, fh, &mirror->dss[dss_id].nfl, mode);
+	return nfs_local_open_fh(clp, NULL, cred, fh, &mirror->dss[dss_id].nfl,
+				 mode);
 #else
 	return NULL;
 #endif
diff --git a/fs/nfs/internal.h b/fs/nfs/internal.h
index 5af6a032f145..415c5c4d0d8f 100644
--- a/fs/nfs/internal.h
+++ b/fs/nfs/internal.h
@@ -474,6 +474,7 @@ struct nfs_local_dio {
 extern void nfs_local_probe_async(struct nfs_client *);
 extern void nfs_local_probe_async_work(struct work_struct *);
 extern struct nfsd_file *nfs_local_open_fh(struct nfs_client *,
+					   const struct nfs_client *,
 					   const struct cred *,
 					   struct nfs_fh *,
 					   struct nfs_file_localio *,
@@ -491,9 +492,9 @@ extern bool nfs_server_is_local(const struct nfs_client *clp);
 static inline void nfs_local_probe(struct nfs_client *clp) {}
 static inline void nfs_local_probe_async(struct nfs_client *clp) {}
 static inline struct nfsd_file *
-nfs_local_open_fh(struct nfs_client *clp, const struct cred *cred,
-		  struct nfs_fh *fh, struct nfs_file_localio *nfl,
-		  const fmode_t mode)
+nfs_local_open_fh(struct nfs_client *clp, const struct nfs_client *state_clp,
+		  const struct cred *cred, struct nfs_fh *fh,
+		  struct nfs_file_localio *nfl, const fmode_t mode)
 {
 	return NULL;
 }
diff --git a/fs/nfs/localio.c b/fs/nfs/localio.c
index 1e72028bc9a6..b2627520bccb 100644
--- a/fs/nfs/localio.c
+++ b/fs/nfs/localio.c
@@ -359,16 +359,18 @@ static u64 nfs_local_clientid(const struct nfs_client *state_clp)
  * Caller must release returned nfsd_file with nfs_to_nfsd_file_put_local().
  */
 static struct nfsd_file *
-__nfs_local_open_fh(struct nfs_client *clp, const struct cred *cred,
-		    struct nfs_fh *fh, struct nfs_file_localio *nfl,
-		    struct nfsd_file __rcu **pnf,
+__nfs_local_open_fh(struct nfs_client *clp, const struct nfs_client *state_clp,
+		    const struct cred *cred, struct nfs_fh *fh,
+		    struct nfs_file_localio *nfl, struct nfsd_file __rcu **pnf,
 		    const fmode_t mode)
 {
 	int status = 0;
 	struct nfsd_file *localio;
 
 	localio = nfs_open_local_fh(&clp->cl_uuid, clp->cl_rpcclient,
-				    cred, fh, nfl, pnf, mode);
+				    cred, fh, nfl, pnf, mode,
+				    state_clp ? &state_clp->cl_uuid : NULL,
+				    nfs_local_clientid(state_clp));
 	if (IS_ERR(localio)) {
 		status = PTR_ERR(localio);
 		switch (status) {
@@ -389,12 +391,16 @@ __nfs_local_open_fh(struct nfs_client *clp, const struct cred *cred,
  * First checking if the open nfsd_file is already cached, otherwise
  * must __nfs_local_open_fh and insert the nfsd_file in nfs_file_localio.
  *
+ * @clp is the client the I/O is done through. @state_clp is the NFSv4
+ * client whose open state covers it, if any: the same client for NFSv4
+ * I/O, the metadata server's client for pNFS I/O to a data server.
+ *
  * Returns a pointer to a struct nfsd_file or NULL.
  */
 struct nfsd_file *
-nfs_local_open_fh(struct nfs_client *clp, const struct cred *cred,
-		  struct nfs_fh *fh, struct nfs_file_localio *nfl,
-		  const fmode_t mode)
+nfs_local_open_fh(struct nfs_client *clp, const struct nfs_client *state_clp,
+		  const struct cred *cred, struct nfs_fh *fh,
+		  struct nfs_file_localio *nfl, const fmode_t mode)
 {
 	struct nfsd_file *nf, __rcu **pnf;
 
@@ -408,7 +414,7 @@ nfs_local_open_fh(struct nfs_client *clp, const struct cred *cred,
 	else
 		pnf = &nfl->ro_file;
 
-	nf = __nfs_local_open_fh(clp, cred, fh, nfl, pnf, mode);
+	nf = __nfs_local_open_fh(clp, state_clp, cred, fh, nfl, pnf, mode);
 	if (IS_ERR(nf))
 		return NULL;
 	return nf;
diff --git a/fs/nfs/pagelist.c b/fs/nfs/pagelist.c
index 71f0ce2bc4ea..2219c0595083 100644
--- a/fs/nfs/pagelist.c
+++ b/fs/nfs/pagelist.c
@@ -1009,7 +1009,7 @@ static int nfs_generic_pg_pgios(struct nfs_pageio_descriptor *desc)
 		struct nfs_client *clp = NFS_SERVER(hdr->inode)->nfs_client;
 
 		struct nfsd_file *localio =
-			nfs_local_open_fh(clp, hdr->cred, hdr->args.fh,
+			nfs_local_open_fh(clp, clp, hdr->cred, hdr->args.fh,
 					  &hdr->args.context->nfl,
 					  hdr->args.context->mode);
 
diff --git a/fs/nfs/write.c b/fs/nfs/write.c
index 0b42d31f7a75..6f70bcb6775e 100644
--- a/fs/nfs/write.c
+++ b/fs/nfs/write.c
@@ -1782,7 +1782,8 @@ nfs_commit_list(struct inode *inode, struct list_head *head, int how,
 	if (NFS_SERVER(inode)->nfs_client->cl_minorversion)
 		task_flags = RPC_TASK_MOVEABLE;
 
-	localio = nfs_local_open_fh(NFS_SERVER(inode)->nfs_client, data->cred,
+	localio = nfs_local_open_fh(NFS_SERVER(inode)->nfs_client,
+				    NFS_SERVER(inode)->nfs_client, data->cred,
 				    data->args.fh, &data->context->nfl,
 				    data->context->mode);
 	return nfs_initiate_commit(NFS_CLIENT(inode), data, NFS_PROTO(inode),
diff --git a/fs/nfs_common/nfslocalio.c b/fs/nfs_common/nfslocalio.c
index e77e42c2d567..676cd350a82b 100644
--- a/fs/nfs_common/nfslocalio.c
+++ b/fs/nfs_common/nfslocalio.c
@@ -335,7 +335,8 @@ struct nfsd_file *nfs_open_local_fh(nfs_uuid_t *uuid,
 		   struct rpc_clnt *rpc_clnt, const struct cred *cred,
 		   const struct nfs_fh *nfs_fh, struct nfs_file_localio *nfl,
 		   struct nfsd_file __rcu **pnf,
-		   const fmode_t fmode)
+		   const fmode_t fmode, const nfs_uuid_t *state_uuid,
+		   u64 clientid)
 {
 	struct net *net;
 	struct auth_domain *dom;
@@ -362,10 +363,18 @@ struct nfsd_file *nfs_open_local_fh(nfs_uuid_t *uuid,
 	dom = uuid->dom;
 	kref_get(&dom->ref);
 	spin_unlock(&uuid->lock);
+	/*
+	 * @clientid belongs to the client that @state_uuid is for. Client IDs
+	 * are only unique within one server, so drop it unless that client
+	 * talks to the server just pinned.
+	 */
+	if (state_uuid != uuid &&
+	    (!state_uuid || rcu_access_pointer(state_uuid->net) != net))
+		clientid = 0;
 	rcu_read_unlock();
 	/* We have an implied reference to net thanks to nfsd_net_try_get */
 	localio = nfs_to->nfsd_open_local_fh(net, dom, rpc_clnt, cred,
-					     nfs_fh, pnf, fmode, 0);
+					     nfs_fh, pnf, fmode, clientid);
 	if (!IS_ERR(localio) && nfs_uuid_add_file(uuid, nfl) < 0) {
 		/*
 		 * Delete the cached file when racing with nfs_uuid_put().
diff --git a/include/linux/nfslocalio.h b/include/linux/nfslocalio.h
index 219ac19b8ca0..d3b48988ed3f 100644
--- a/include/linux/nfslocalio.h
+++ b/include/linux/nfslocalio.h
@@ -96,7 +96,8 @@ struct nfsd_file *nfs_open_local_fh(nfs_uuid_t *,
 		   struct rpc_clnt *, const struct cred *,
 		   const struct nfs_fh *, struct nfs_file_localio *,
 		   struct nfsd_file __rcu **pnf,
-		   const fmode_t);
+		   const fmode_t, const nfs_uuid_t *state_uuid,
+		   u64 clientid);
 
 static inline void nfs_to_nfsd_net_put(struct net *net)
 {

-- 
2.56.1


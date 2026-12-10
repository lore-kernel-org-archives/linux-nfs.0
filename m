Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908239;
	b=HOgMBqP/DZU5sWKHRWcw+7XwU9YTnbjIrs2zk07joi1Tbp3l+uTDsT7/tWNf1DGf0ngW
	 2hPdsRminFtLr1+U93bV1zfq//TzYQKyeb2/mxu/jLEkj5wYUvsl19e/OqGVM4zdMdIFq
	 dqc6JhP8QxIPADg85ARj+kMq1/02RVUU755GzhwW91J+Jvf6YWj5SeVU/ozsSN3XTLSEn
	 //Wewa3VByeNtu2hBW3/SwT9M+4LYGEFz6KNItGN5kJfxnIXHOuv4NEZz6i04bt1OAGGW
	 qSZf71TCQ+n7qok5k7hGLvNbBNyXK490Z3o8FRAPajvK6A+UidWnbedGSrSSV+eAlQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908239;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=zyG5uuYiwRgueoYO9AB2v8pnnhky+3yyxapQSFm1u80=;
	b=CMC7inEBq6hN+GD6d/vRMyB4AOFRDHg5VCM4z6h12DHYt8tImIDyJ5oMVQnk1R4TBrWj
	 bfsnnUGw30pY4U6TMUJxhV9lGDVnFXUHV/CN5IN1HzSiRHXjr2o3ShLdmDaUNF60i8DLR
	 Go680vmjvSNng028eSKGgddNoKlF/GiSoRM+IqbJ6bnzEKSvwQboNJJxoI/LFF9SW3RdJ
	 EepY4VMtUhJrg8jorIk8a4OZkrOZwmiuZKhJtuEz0OIkolg8jJL8F4YcEyNDqBuljZ8wr
	 DGKOiRGlm6uqrVY+EzdLZxKYcXQdEpVzlecaVVYmpqLk08IDOLpLNgR+wwfiSW7/IiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXvuRhHg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DD4F606A329
	for <linux-nfs@vger.kernel.org>; Thu, 10 Dec 2026 13:10:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXvuRhHg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1C861F0092B;
	Thu, 10 Dec 2026 13:10:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908238;
	bh=zyG5uuYiwRgueoYO9AB2v8pnnhky+3yyxapQSFm1u80=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=OXvuRhHgkKc9PRZAKSmJL2mOTPAJ0hJcrcY31N1r8jwCkizbkZ4X5QkIW0M73JQ1z
	 CHi5cs3cM/RBQg04dvPXqq/YP8MPKYUAbvSxseSDXiwpExOM7OhchHOKjLWs5I0URo
	 7S2skefLoo5W4BOacdWbv5HoA6KxRtvhx+MiZfmHydiup9Oy0/vUqWZaHqMvjcOhaa
	 G9WOHhFf9P7BhMI4bH9vXAPNCyUIl8qLU12zXCsQxYw0trCa/0FCc8AFRL3phAA1Sk
	 J/rIGgEIJSKE0YipTEZgMeU+/YWDfUjf0A2jx9DHHqsqcO9mfzLXmaZMsxOz6vdWgF
	 jU7Ce6DXuB+Aw==
From: Jeff Layton <jlayton@kernel.org>
Date: Thu, 10 Dec 2026 08:10:25 -0500
Subject: [PATCH v3 2/3] NFS: tell nfsd which client a LOCALIO open is for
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
Message-Id: <20261210-localio-deleg-v3-2-e5f34f53310b@kernel.org>
References: <20261210-localio-deleg-v3-0-e5f34f53310b@kernel.org>
In-Reply-To: <20261210-localio-deleg-v3-0-e5f34f53310b@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Trond Myklebust <trondmy@kernel.org>, 
 Anna Schumaker <anna@kernel.org>, 
 Weston Andros Adamson <dros@primarydata.com>, 
 Mike Snitzer <snitzer@kernel.org>
Cc: Anna Schumaker <anna.schumaker@oracle.com>, linux-nfs@vger.kernel.org, 
 Trond Myklebust <trond.myklebust@hammerspace.com>, 
 Jeff Layton <jlayton@kernel.org>, 
 Anna Schumaker <anna.schumaker@hammerspace.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=9161; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=xhKRHg9e81gH/kRHqXR9ziUuhNBgcXNP3kP9syZnCMk=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrGqTKftsozfoYpO4pGnAEWHAy+JpgT79td2zVx
 mCTsKjtmKaJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxqkygAKCRAADmhBGVaC
 FR1qEACWWgtbMsihbnxNQmSZtNuI5DHft+VZGJGh2IjkvTeG2bULysWl0VFP+mMn4MbBC2pDgku
 8iTd+6qgkPtio8esbTys0Br0WjXRoS4X+EOnEOV3Q3BmuOdvMea0FzDkyXpUUuz6Mbcr5GAzNmV
 hgQWMnAqC9Z7lnF3cLZ2IFluXJ1XX2iryuCICgqqPMG2pOXPk4iFilGuXa/WjJwKPvOgErlPCrZ
 7pQI/W/etkVQYrz1Pk8ZkHAPL+2QdUUFefjfGOxJgnl4+I9wZPI5k+oVEKbZRlVo8HjlDxogy1+
 KIDkWxA9lQiEAm3BshG0iTlk3M745hhnNk+ftnSLp83mu529Wqpzsv+zBVSOksa5HBoQoH+HKQ7
 UkQcOzp97oYqxzB0wduEymFDuXKVoAgBtgF7fck2U1GWtdw0uBzDPIg690a84XQnbGEAg62/LY9
 HBgjZDQobN5tX6wpdL+HTfrXNxjrFUdkpVhhWBL4HiV51QO0HPpgg+R3Be8Ao/jVkYsOlKwEPQT
 c4ocLKNGhNPnUajGtQcZWClc5XXiAu+JX4zlM1KEyNXqELgEhYKdhWgWaR2fgVilLb5WLPgtx/H
 dVr+9tX0uLv1IbSkHLe32x+O3+ShBaw3HrX6x34jyBGg515dhc36CYmz7h6i2CxWYl9pe0SX5vO
 3d2R4MzPfH4dWgw==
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
 fs/nfs/internal.h                      |  7 +++---
 fs/nfs/localio.c                       | 39 +++++++++++++++++++++++++++-------
 fs/nfs/pagelist.c                      |  2 +-
 fs/nfs/write.c                         |  3 ++-
 fs/nfs_common/nfslocalio.c             | 13 ++++++++++--
 include/linux/nfslocalio.h             |  3 ++-
 7 files changed, 53 insertions(+), 17 deletions(-)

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
index 7f8d794581a3..c38476d1a8c8 100644
--- a/fs/nfs/localio.c
+++ b/fs/nfs/localio.c
@@ -334,6 +334,23 @@ static inline void nfs_local_file_put(struct nfsd_file *localio)
 	nfs_to_nfsd_file_put_local(&nf);
 }
 
+/*
+ * The NFSv4 client ID of @state_clp, so that nfsd doesn't recall that
+ * client's own delegations, or 0 if there is none. nfs_open_local_fh()
+ * only passes it on if @state_clp talks to the server it opens the file
+ * on, since client IDs are only unique within one server.
+ */
+static u64 nfs_local_clientid(const struct nfs_client *state_clp)
+{
+#if IS_ENABLED(CONFIG_NFS_V4)
+	if (!state_clp || state_clp->rpc_ops->version != 4)
+		return 0;
+	return state_clp->cl_clientid;
+#else
+	return 0;
+#endif
+}
+
 /*
  * __nfs_local_open_fh - open a local filehandle in terms of nfsd_file.
  *
@@ -341,16 +358,18 @@ static inline void nfs_local_file_put(struct nfsd_file *localio)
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
@@ -371,12 +390,16 @@ __nfs_local_open_fh(struct nfs_client *clp, const struct cred *cred,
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
 
@@ -390,7 +413,7 @@ nfs_local_open_fh(struct nfs_client *clp, const struct cred *cred,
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
index 6b4746dde88a..5a92a0ca955b 100644
--- a/include/linux/nfslocalio.h
+++ b/include/linux/nfslocalio.h
@@ -92,7 +92,8 @@ struct nfsd_file *nfs_open_local_fh(nfs_uuid_t *,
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


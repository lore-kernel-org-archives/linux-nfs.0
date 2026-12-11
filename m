Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998041;
	b=GfnyNQWhsPO+IQhrESnjh8XwNq8Hxe+W+VRRVm7rz2TLTZKlb3xkFXL2bmKPdomA0yUX
	 PfZRoCWOlBRbVEDW8VGcV64N/T8U962ywCTuKrRahYZrpNe7cEW7NjIQvRsBBbemMcnWn
	 dmnuSPcvAyXA1TaChqptuT3RHcJqVyjePi8G1mFw2Q3KWGqVhPUxkoGJNSBSiLVosv/AP
	 kpWBMkvFQmVGFV6goXWgbaJYtqP419l7mDLEnzT7rTGhy7wNNjahdn0aDqlleYk6nVK8p
	 I+t2pj6XSPDzYoE6tqBfn4iutcuXehCgV1xwvKc3sVEdbvi7Y1Ume2sDL7rJJGcXZWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998041;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=SUilmfJNLIIb3sexCn5xGD2Qzca1VVpwPiTciezu+qM=;
	b=iZYwTI/eO/w0RfpUCuvV1hxMoGBSCilIbcVtf5JLyXaIUkt7/kJsErOxNZAReIE8YAl8
	 zcY1+exe8oGW1xl0XTPjb9iYzJlPE47FmSYBwl0KKq5bztMVFmxRIw9lj2wc4hcQwHEIQ
	 63I/FbQVPULj+NmQqGEk5DHAwH4A1qgT4keirjJTkWs4ReCy6cPHCRiKNsX2+IlbDuWmP
	 WkTgFcOP8eeziErLrfiFF+u/iZ0Eyt/yChqN6hRroADQFcf0dWmhkZMJGxsiLyXfFMF5R
	 gjT5Mv0eEQm4nsr3jWPv85u0gxih2hziPRvKbTuthtw8/kw4q+vZJA+Vdc+jbJmPgUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LK5Kz66P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 221ED606A329;
	Fri, 11 Dec 2026 14:07:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LK5Kz66P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F5031F00A21;
	Fri, 11 Dec 2026 14:07:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998040;
	bh=SUilmfJNLIIb3sexCn5xGD2Qzca1VVpwPiTciezu+qM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=LK5Kz66PXPaZVajVdOZm7dYkPVCtHYMagh/4IPtC1F+aNUIwDt+5TJt0dPNdh1Qp3
	 fDN1HyB215Kt2bEC3kEKWg74gUS9DTpcBxkYGwFGvYsBPxUxamG13U1L1Si/hvBGqE
	 /cCO8KElFVcLawKOnCPA0vN6Dey0UqC6VamZ4/vq4uk6qU+xRKtZDQSpF6TE9xyofF
	 Ntwk+wFzl+utx5AOm11Uqj4okVilzvJv3yBsPh/sspQjpYQML+FupP19s1shWDXwOE
	 6qw4H2n5sgyWxynncmJg1KEutxN7gzvrLHBVc39hXarzQ2rS9qLPXqu1OuKvhgvb3b
	 2YB2pjrvBrlmA==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 11 Dec 2026 09:06:29 -0500
Subject: [PATCH v2 23/23] NFS: ignore the write delegation space_limit on
 close()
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
Message-Id: <20261211-nfs-write-congestion-v2-23-decc926ca54e@kernel.org>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
In-Reply-To: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Jan Kara <jack@suse.cz>, Sagi Grimberg <sagi@grimberg.me>, 
 Jeff Layton <jlayton@kernel.org>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=16413; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=CmHUJHzDnmFybJpPZYcTk4AYticloDCxwsIFHppWOUQ=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrHAN/QJXgzraHvkFtgaY2Owg4qy5YWaNtdOy0B
 Sobezz39amJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxwDfwAKCRAADmhBGVaC
 FZfzD/9yOCIV7mnxdPjh7wwasOi36Rd+VbcT1788bg3HkTDeVyCkSRn4n2hsE9Diwb/wboSRk0E
 CE30CVO1UNqSpphUEwQjsgF726rXvstPuT7OMwYAvKk+8f+9733jJWJmjMsnHqSj4c0BDWUyAd5
 GO+Svc3uRMPpVpokbMMOfqh6C7BbP6yWbzZqPRoPinFoaZHGEh28HMd1TCAuZs7aE1qEpcNIBma
 uJCCtDue5sphGSr7n2QZs0sNGjSls+JtWSolZsfb67b7HxT4va5tQjQf79HgApKiYCdNXVrQYfM
 42I5b0a8awLKe+g928R+Bzqy+Rvz9EERSRSocbHOUVPvDc1dH2xgWkPUzuP4mNiE2V9JCQwTP4b
 FANhBIs90LCTaEnXP9gsH5ObfdQ46fLwL6frrrHue9AH2Maj+4vNtxK0rlsPRKm01TSCBBGf2pz
 MWXX2XBkYd6HkQYMn54bMk9iAXopvdFINH8LQqjasw2g4jnSzcowllkTYvKQtaLQi33JwwPfzae
 GsmdRdvrqhg58A+Nn79yElqVpURmArym2hhH0e0Z19P8hmgJYkdI2tfSQbD9gMgaCNMH1PZsttb
 L4nlKR28LZPtCNIsOyF9YCK1NjmpmYzdqvyGWeYLuSpInbXei7iPRgZ0OPno0laxbeMVYwALpbU
 yg90T9sUO6gsmDw==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

Commit 5445b1fbd123 ("NFSv4: Respect the server imposed limit on how
many changes we may cache") made close() write back, COMMIT and wait
whenever outstanding requests exceed the write delegation's
space_limit. Servers that send a limit of 0, knfsd included, therefore
get no close() benefit from write delegations, which knfsd now grants
even on write-only opens.

The limit is not worth honoring:

- RFC 8881 says only that the client "should" abide by space_limit;
  exceeding it leaves the server's behavior undefined, and knfsd just
  returns NFS4ERR_NOSPC/NFS4ERR_DQUOT on WRITE or COMMIT.
- Error reporting is pointless. close() is not required to flush, and
  most filesystems don't, so checking for writeback errors there is
  unreliable at best: the failing writeback may not have happened yet.
  Applications that care must fsync(), which this doesn't change;
  errors are still recorded in the mapping and reported there.

So close() now calls nfs_flush_nowait() under any write delegation that
isn't being returned, as it already did when the space_limit allowed the
client to cache the data, and nfs4_delegation_flush_on_close() goes
away. It starts writeback of the whole file without waiting for
congestion, and hands what it doesn't reach to a throttled work item. A
file that fits in one WRITE still goes out as a single FILE_SYNC WRITE
with no COMMIT.

No other client can open the file while the delegation is held, and
the previous patches make the return of a write delegation wait until
the data written before the last close() is on the server. So
close-to-open consistency still holds when close() no longer waits,
whatever the space_limit.

The test used an unmodified knfsd, which sends a space_limit of 0. The
client and server connect over 25GbE, and the export is XFS on NVMe.
Compared to an unpatched client, the results changed as follows:

- One thread creates, writes and closes 64KiB files: the rate
  increased from ~2,500 to ~4,300 files/s.
- One thread creates, writes and closes 1MiB files: the rate increased
  from ~590 to ~1,150 files/s.
- close() of a 64KiB file: the time decreased from 0.21ms to ~4us.
- close() of a 1GB file: the time decreased from 1.2s to 1ms.

Nothing reads the space_limit any more, so stop keeping it: remove
pagemod_limit from struct nfs_delegation and struct
nfs4_open_delegation, and the arguments of nfs_inode_set_delegation()
and nfs_inode_reclaim_delegation() that carried it. decode_space_limit()
now only skips it in the OPEN reply.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 Documentation/admin-guide/nfs/nfs-client.rst | 41 ++++++++++++++--------------
 fs/nfs/delegation.c                          | 37 ++-----------------------
 fs/nfs/delegation.h                          |  6 ++--
 fs/nfs/nfs4file.c                            | 16 +++++------
 fs/nfs/nfs4proc.c                            |  4 +--
 fs/nfs/nfs4xdr.c                             | 31 ++++++---------------
 include/linux/nfs_xdr.h                      |  1 -
 7 files changed, 41 insertions(+), 95 deletions(-)

diff --git a/Documentation/admin-guide/nfs/nfs-client.rst b/Documentation/admin-guide/nfs/nfs-client.rst
index 28cc078aa8f4..7acd23a3a75b 100644
--- a/Documentation/admin-guide/nfs/nfs-client.rst
+++ b/Documentation/admin-guide/nfs/nfs-client.rst
@@ -76,27 +76,26 @@ the client instance is marked congested, and a process writing back
 dirty data to it waits after its next WRITE until the count falls to
 three quarters of the limit. This applies to writeback by the flusher
 threads as well as to fsync(), close() and sync(). The exception is
-close() of a file under an NFSv4 write delegation whose space_limit lets
-the client keep the data cached: it starts writeback without waiting,
-and once the server is congested it hands the remaining dirty data to a
-background work item, which is throttled as usual. When the delegation
-is returned, the data written before the last such close() is written
-back and committed before the delegation goes, so that other clients
-opening the file afterwards see it. If the server recalled the
-delegation, so that another client is waiting for it, that writeback is
-not throttled. On a mount with nocto, the delegation is returned without
-waiting. Data that the client is still gathering into a WRITE is not
-counted, and O_DIRECT writes are neither counted nor throttled.
-Writeback of a single page that the client starts itself, for example
-before it reads the page, writes to it through another open file, or
-releases it, is counted but never waits. A value of 0 makes each writer
-wait after every WRITE until all WRITEs in flight to that server have
-completed. If one folio of the page cache needs several WRITEs, because
-it is larger than wsize, the writer waits only after the last of them.
-fsync(), close() and sync() don't wait after the last WRITE they send,
-since they go on to wait for their own WRITEs instead, but they can wait
-just before it, if that WRITE finishes a folio whose earlier WRITEs
-found the server congested.
+close() of a file under an NFSv4 write delegation that is not being
+returned, which never waits: it starts writeback, and once the server is
+congested it hands the remaining dirty data to a background work item,
+which is throttled as usual. When the delegation is returned, the data
+written before the last such close() is written back and committed
+before the delegation goes, so that other clients opening the file
+afterwards see it. If the server recalled the delegation, so that
+another client is waiting for it, that writeback is not throttled. On a
+mount with nocto, the delegation is returned without waiting. Data that
+the client is still gathering into a WRITE is not counted, and O_DIRECT
+writes are neither counted nor throttled. Writeback of a single page
+that the client starts itself, for example before it reads the page,
+writes to it through another open file, or releases it, is counted but
+never waits. A value of 0 makes each writer wait after every WRITE until
+all WRITEs in flight to that server have completed. If one folio of the
+page cache needs several WRITEs, because it is larger than wsize, the
+writer waits only after the last of them. fsync(), close() and sync()
+don't wait after the last WRITE they send, since they go on to wait for
+their own WRITEs instead, but they can wait just before it, if that
+WRITE finishes a folio whose earlier WRITEs found the server congested.
 
 All mounts of one server that use the same server address, NFS version
 and minor version, transport protocol, network namespace and transport
diff --git a/fs/nfs/delegation.c b/fs/nfs/delegation.c
index 0b5278c14e86..fe90ef360f8a 100644
--- a/fs/nfs/delegation.c
+++ b/fs/nfs/delegation.c
@@ -256,13 +256,12 @@ static int nfs_delegation_claim_opens(struct inode *inode,
  * @cred: credential to use for request
  * @type: delegation type
  * @stateid: delegation stateid
- * @pagemod_limit: write delegation "space_limit"
  * @deleg_type: raw delegation type
  *
  */
 void nfs_inode_reclaim_delegation(struct inode *inode, const struct cred *cred,
 				  fmode_t type, const nfs4_stateid *stateid,
-				  unsigned long pagemod_limit, u32 deleg_type)
+				  u32 deleg_type)
 {
 	struct nfs_delegation *delegation;
 	const struct cred *oldcred = NULL;
@@ -271,15 +270,13 @@ void nfs_inode_reclaim_delegation(struct inode *inode, const struct cred *cred,
 	delegation = rcu_dereference(NFS_I(inode)->delegation);
 	if (!delegation) {
 		rcu_read_unlock();
-		nfs_inode_set_delegation(inode, cred, type, stateid,
-					 pagemod_limit, deleg_type);
+		nfs_inode_set_delegation(inode, cred, type, stateid, deleg_type);
 		return;
 	}
 
 	spin_lock(&delegation->lock);
 	nfs4_stateid_copy(&delegation->stateid, stateid);
 	delegation->type = type;
-	delegation->pagemod_limit = pagemod_limit;
 	/*
 	 * The server compares the change attribute in a CB_GETATTR reply
 	 * with its own at the time it granted this reclaim, which the
@@ -462,7 +459,6 @@ nfs_update_inplace_delegation(struct nfs_server *server,
 		delegation->stateid.seqid = update->stateid.seqid;
 		smp_wmb();
 		delegation->type = update->type;
-		delegation->pagemod_limit = update->pagemod_limit;
 		if (test_bit(NFS_DELEGATION_REVOKED, &delegation->flags)) {
 			delegation->change_attr = update->change_attr;
 			nfs_update_delegation_cred(delegation, update->cred);
@@ -479,14 +475,13 @@ nfs_update_inplace_delegation(struct nfs_server *server,
  * @cred: cred to use for subsequent delegation processing
  * @type: delegation type
  * @stateid: delegation stateid
- * @pagemod_limit: write delegation "space_limit"
  * @deleg_type: raw delegation type
  *
  * Returns zero on success, or a negative errno value.
  */
 int nfs_inode_set_delegation(struct inode *inode, const struct cred *cred,
 			     fmode_t type, const nfs4_stateid *stateid,
-			     unsigned long pagemod_limit, u32 deleg_type)
+			     u32 deleg_type)
 {
 	struct nfs_server *server = NFS_SERVER(inode);
 	struct nfs_client *clp = server->nfs_client;
@@ -504,7 +499,6 @@ int nfs_inode_set_delegation(struct inode *inode, const struct cred *cred,
 	nfs4_stateid_copy(&delegation->stateid, stateid);
 	refcount_set(&delegation->refcount, 1);
 	delegation->type = type;
-	delegation->pagemod_limit = pagemod_limit;
 	delegation->change_attr = inode_peek_iversion_raw(inode);
 	delegation->cred = get_cred(cred);
 	delegation->inode = inode;
@@ -2090,31 +2084,6 @@ bool nfs4_delegation_defer_close(struct inode *inode)
 	return ret;
 }
 
-/**
- * nfs4_delegation_flush_on_close - Check if we must flush file on close
- * @inode: inode to check
- *
- * This function checks the number of outstanding writes to the file
- * against the delegation 'space_limit' field to see if
- * the spec requires us to flush the file on close.
- */
-bool nfs4_delegation_flush_on_close(const struct inode *inode)
-{
-	struct nfs_inode *nfsi = NFS_I(inode);
-	struct nfs_delegation *delegation;
-	bool ret = true;
-
-	rcu_read_lock();
-	delegation = rcu_dereference(nfsi->delegation);
-	if (delegation == NULL || !(delegation->type & FMODE_WRITE))
-		goto out;
-	if (atomic_long_read(&nfsi->nrequests) < delegation->pagemod_limit)
-		ret = false;
-out:
-	rcu_read_unlock();
-	return ret;
-}
-
 int nfs4_delegation_hash_alloc(struct nfs_server *server)
 {
 	int delegation_buckets, i;
diff --git a/fs/nfs/delegation.h b/fs/nfs/delegation.h
index f4fd9925cbbc..20f1dd0e965c 100644
--- a/fs/nfs/delegation.h
+++ b/fs/nfs/delegation.h
@@ -22,7 +22,6 @@ struct nfs_delegation {
 	struct inode *inode;
 	nfs4_stateid stateid;
 	fmode_t type;
-	unsigned long pagemod_limit;
 	__u64 change_attr;
 	unsigned long test_gen;
 	unsigned long flags;
@@ -53,10 +52,10 @@ enum {
 
 int nfs_inode_set_delegation(struct inode *inode, const struct cred *cred,
 			     fmode_t type, const nfs4_stateid *stateid,
-			     unsigned long pagemod_limit, u32 deleg_type);
+			     u32 deleg_type);
 void nfs_inode_reclaim_delegation(struct inode *inode, const struct cred *cred,
 				  fmode_t type, const nfs4_stateid *stateid,
-				  unsigned long pagemod_limit, u32 deleg_type);
+				  u32 deleg_type);
 void nfs4_inode_return_delegation(struct inode *inode);
 bool nfs4_inode_hold_delegation(struct inode *inode);
 void nfs4_inode_return_held_delegation(struct inode *inode, bool discard);
@@ -99,7 +98,6 @@ void nfs_mark_delegation_referenced(struct nfs_delegation *delegation);
 int nfs4_have_delegation(struct inode *inode, fmode_t type, int flags);
 int nfs4_check_delegation(struct inode *inode, fmode_t type);
 bool nfs4_delegation_defer_close(struct inode *inode);
-bool nfs4_delegation_flush_on_close(const struct inode *inode);
 void nfs_inode_find_delegation_state_and_recover(struct inode *inode,
 		const nfs4_stateid *stateid);
 void nfs4_inode_make_writeable(struct inode *inode);
diff --git a/fs/nfs/nfs4file.c b/fs/nfs/nfs4file.c
index 5750955fb672..c194feb7a6d0 100644
--- a/fs/nfs/nfs4file.c
+++ b/fs/nfs/nfs4file.c
@@ -122,16 +122,14 @@ nfs4_file_flush(struct file *file, fl_owner_t id)
 		return 0;
 
 	/*
-	 * If we're holding a write delegation, then check if we're required
-	 * to flush the i/o on close. If not, then just start the i/o now,
-	 * without waiting for congestion caused by other files. No other
-	 * client can open the file until the delegation is returned, and
-	 * the return waits until the data written before this close() is
-	 * on the server, except on a nocto mount or after most of a lease
-	 * period.
+	 * Under a write delegation, start the i/o without waiting for it,
+	 * and if the server is congested, stop and leave the rest to a
+	 * work item. No other client can open the file until the
+	 * delegation is returned, and the return waits until the data
+	 * written before this close() is on the server, except on a nocto
+	 * mount or after most of a lease period.
 	 */
-	if (!nfs4_delegation_flush_on_close(inode) &&
-	    nfs4_delegation_defer_close(inode))
+	if (nfs4_delegation_defer_close(inode))
 		return nfs_flush_nowait(file->f_mapping);
 
 	/* Flush writes to the server and return any errors */
diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
index ee66b9b9abc1..6a3461af3a64 100644
--- a/fs/nfs/nfs4proc.c
+++ b/fs/nfs/nfs4proc.c
@@ -1993,13 +1993,11 @@ nfs4_process_delegation(struct inode *inode, const struct cred *cred,
 	case NFS4_OPEN_CLAIM_PREVIOUS:
 		nfs_inode_reclaim_delegation(inode, cred, delegation->type,
 					     &delegation->stateid,
-					     delegation->pagemod_limit,
 					     delegation->open_delegation_type);
 		break;
 	default:
 		nfs_inode_set_delegation(inode, cred, delegation->type,
 					 &delegation->stateid,
-					 delegation->pagemod_limit,
 					 delegation->open_delegation_type);
 	}
 	if (delegation->do_recall)
@@ -4498,7 +4496,7 @@ static int _nfs4_proc_getattr(struct nfs_server *server, struct nfs_fh *fhandle,
 			if (gdd_res.status != GDD4_OK)
 				break;
 			nfs_inode_set_delegation(inode, current_cred(),
-						 FMODE_READ, &gdd_res.deleg, 0,
+						 FMODE_READ, &gdd_res.deleg,
 						 NFS4_OPEN_DELEGATE_READ);
 			break;
 		case -ENOTSUPP:
diff --git a/fs/nfs/nfs4xdr.c b/fs/nfs/nfs4xdr.c
index c0971af20154..99b946e7e6fe 100644
--- a/fs/nfs/nfs4xdr.c
+++ b/fs/nfs/nfs4xdr.c
@@ -5216,29 +5216,14 @@ static int decode_lookupp(struct xdr_stream *xdr)
 	return decode_op_hdr(xdr, OP_LOOKUPP);
 }
 
-/* This is too sick! */
-static int decode_space_limit(struct xdr_stream *xdr,
-		unsigned long *pagemod_limit)
+/*
+ * The client doesn't use the space_limit. Skip the nfs_space_limit4: a
+ * limitby4 and either arm of the union, which are both 8 bytes long.
+ */
+static int decode_space_limit(struct xdr_stream *xdr)
 {
-	__be32 *p;
-	uint32_t limit_type, nblocks, blocksize;
-	u64 maxsize = 0;
-
-	p = xdr_inline_decode(xdr, 12);
-	if (unlikely(!p))
+	if (unlikely(!xdr_inline_decode(xdr, 12)))
 		return -EIO;
-	limit_type = be32_to_cpup(p++);
-	switch (limit_type) {
-	case NFS4_LIMIT_SIZE:
-		xdr_decode_hyper(p, &maxsize);
-		break;
-	case NFS4_LIMIT_BLOCKS:
-		nblocks = be32_to_cpup(p++);
-		blocksize = be32_to_cpup(p);
-		maxsize = (uint64_t)nblocks * (uint64_t)blocksize;
-	}
-	maxsize >>= PAGE_SHIFT;
-	*pagemod_limit = min_t(u64, maxsize, ULONG_MAX);
 	return 0;
 }
 
@@ -5264,8 +5249,8 @@ static int decode_rw_delegation(struct xdr_stream *xdr,
 	case NFS4_OPEN_DELEGATE_WRITE:
 	case NFS4_OPEN_DELEGATE_WRITE_ATTRS_DELEG:
 		res->type = FMODE_WRITE|FMODE_READ;
-		if (decode_space_limit(xdr, &res->pagemod_limit) < 0)
-				return -EIO;
+		if (decode_space_limit(xdr) < 0)
+			return -EIO;
 	}
 	return decode_ace(xdr, NULL);
 }
diff --git a/include/linux/nfs_xdr.h b/include/linux/nfs_xdr.h
index 6288580aacbd..c05401930197 100644
--- a/include/linux/nfs_xdr.h
+++ b/include/linux/nfs_xdr.h
@@ -468,7 +468,6 @@ struct nfs4_open_delegation {
 			fmode_t			type;
 			__u32			do_recall;
 			nfs4_stateid		stateid;
-			unsigned long		pagemod_limit;
 		};
 		struct {
 			__u32			why_no_delegation;

-- 
2.56.1


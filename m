Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598026;
	b=Afg2r1p1jFlK9K97Ig5jNmfpi2TFG0LrAVntyrPS7d7Qkf3+3M7L+mwSm+wu8/5JI7UK
	 /wo3139nXdqO0QjIA2koAOaH3sQVoypVgmxgp960U/eaQ9v1oXaqfpPcXUNEi3uM9R3Ya
	 t9jinamNcvcyswPQd/XybWUVCV4gYCCOc8yKquJf4sThtoWgRrZQOXlWC5K/+q5EKbvms
	 KOS9MFeA2Ubox8UFi+zBW3oD12BXLBirz6y8KVdwWsF86uQyzDNcCdwWNMpDuZ8sUJg0I
	 1M8NSOgBSYPSK/R7BHgYfPeJbvv1JCN4qh6HXIyDZru0fyxn3+aDV5DvkqkvjTQZ+Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598026;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=XSHiWV+kFOLCXKEz7/CNvZm3raRTu50ijxShWJxmM4g=;
	b=v4tQn+u5lgL9RVAyZnAg/MijiTQhhb/+Skz8cXeu3931AzmNYnqsmmFCM7mQU2Fmxxm+
	 r+2e2cOZzCNn38H7hhSaAs9f/dstq8/OuOj/9rMj8BDo/18QnQDuv91i3owl4QuBce5Ck
	 YKUHsiILj1CAuZdjej/brHlccaNPpigYYpw77sIr2l5tW1e1AnKfhMvWDmGrg27JsE6V/
	 UmMAnsXG7OdlgEzy7MNSMg97cAvK3fxfo9Y6eMII79S0n2Jwl2IlAhX8xTVQuaiA/Pyj4
	 SMO1C+BhdVFzW1vtB5Gvu66SrX4a94skGVvsvFqePc8Tw78ao15oVUTQFdiRG7Om4FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jy0jU7z3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5684C606A68B;
	Fri, 18 Dec 2026 12:47:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jy0jU7z3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16F001F000D9;
	Fri, 18 Dec 2026 12:47:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598026;
	bh=XSHiWV+kFOLCXKEz7/CNvZm3raRTu50ijxShWJxmM4g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Jy0jU7z3MWwlQCZdPDTMWh4n8ZNxwVc2faJBdqdYZ0H9jQKYq9GL3rVlAyeyl1k53
	 IyU/1Sg2pAgpyXd76JyUI2ZQ3Utkc1J5NzUG+z5uourZUEsLwefc/G68lPMpkVs0h9
	 x471CdWQ0/9qc5RZXv6yplfznRrdv+GCWDmjfaFD+s4e+dx89TiInhUCpQNk+QUWWJ
	 PLzQUQH4+ymuj+kybFXeQ7DtzqW+Z/AYqAY08kj9Tg4Lpu9lvGsqtW47AN7Q8Fsfxx
	 PUSJVMmJlxY4Ct7EBGFQzYOyV5GvSs8GO5EYnYg7F713z+KkogMicdistXwf3B1beF
	 A+hUwhFd5qX3Q==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:46:35 -0500
Subject: [PATCH v3 26/26] NFS: ignore the write delegation space_limit on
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
Message-Id: <20261218-nfs-write-congestion-v3-26-1da701b0b38a@kernel.org>
References: <20261218-nfs-write-congestion-v3-0-1da701b0b38a@kernel.org>
In-Reply-To: <20261218-nfs-write-congestion-v3-0-1da701b0b38a@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Tim Menninger <tmenninger@everpuredata.com>, 
 Gary Kim <gakim@janestreet.com>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, Jeff Layton <jlayton@kernel.org>, 
 linux-nfs@vger.kernel.org, linux-doc@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=17653; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=X1RS+9T4xymk1A6plX6/5Gez8fPdEOkeqS9CcXh3e8M=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJSsqmCsuxddYhqbvyc6GJDcSqONAB30i8DbYw
 6YP5AQwgtyJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUrKgAKCRAADmhBGVaC
 FSJMEACoozGkaBCGUIC59eekSv5fo4ZAn7bSs9dqF1hlrfr3Y9lOD7wfDxAyL2TBSf3scLUtQ9s
 9fvRE9rlLEyeLhwCb5xIC4fzHoh0cPTuncycK/AIkmnUitgaiPGBNI7s8cfprnHLHQqf0Z2YLcl
 Vrh5RLKWvpxemTNrUyARprduven2Iy443OTnI67LIge0GBcLGJsIc4IkqdNTvI8wAcgzi8Sms+y
 wxYI/cE3nds4gXtFzEjijvPYjv26ju4Ck/rBbzz6Xu345te5HyAwSTKkqHemsHJRzPWnjyvzXWa
 Zm8aZhyFL+V0Da8LBEE7zT1QSS349/CPetdAC+7pEGj660Yroof0phQnvsmNT+FZfcmJxXoLAYV
 uA9Gpr0D2vsaDuGa9UMcHuVKxyq1jLPkAtScf0OCsCWSF8ZWLN1CI3mEJ2G3KQ165V3SA3DH3qN
 efgmRfualIH/TPanRgFfJ4EvSPfHxd7wz0oFvsOEKNFqk4aJ8JjND1jrfifoVEzWR7Z4e0pTUcT
 nG5HLplltRCJ13KRYaum9yilO/y61nomH2A5RZlvZLXpWWeqhzS4qlk9NizI0bhsqWdLQs5OMKa
 /WsvmmJunwJkacIBuW+GyvNWKv9Vb6n3CpZSri19Yznnl6QgGZktsjyQDseceic6pO9C3UNep4D
 cWv1OPdaflKNi9g==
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
 Documentation/admin-guide/nfs/nfs-client.rst | 57 ++++++++++++++--------------
 fs/nfs/delegation.c                          | 37 ++----------------
 fs/nfs/delegation.h                          |  6 +--
 fs/nfs/nfs4file.c                            | 16 ++++----
 fs/nfs/nfs4proc.c                            |  4 +-
 fs/nfs/nfs4xdr.c                             | 31 ++++-----------
 include/linux/nfs_xdr.h                      |  1 -
 7 files changed, 50 insertions(+), 102 deletions(-)

diff --git a/Documentation/admin-guide/nfs/nfs-client.rst b/Documentation/admin-guide/nfs/nfs-client.rst
index f0c27541d57b..ea5e3f7d32cc 100644
--- a/Documentation/admin-guide/nfs/nfs-client.rst
+++ b/Documentation/admin-guide/nfs/nfs-client.rst
@@ -76,34 +76,35 @@ the client instance is marked congested, and a process writing back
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
-found the server congested. On a mount with write=eager, write() starts
-writeback of the data it wrote and does not wait for it, so that
-writeback waits after its last WRITE as well. On such a mount, fsync()
-and close() do too, if they send any WRITEs. Since integrity writeback
-sends its last WRITE without waiting, enough fsync() callers writing
-small files can keep a server congested, so fsync(), close() and sync(),
-and write() on a write=eager mount, wait at most a second at a time
-before they send another WRITE.
+close() of a file under an NFSv4 write delegation that is not being
+returned, which never waits: it starts writeback, and once the server is
+congested it hands the remaining dirty data to a background work item,
+which is throttled as usual. When the delegation is returned, the data
+written before the last such close() is written back and committed
+before the delegation goes, so that other clients opening the file
+afterwards see it. If the server recalled the delegation, so that
+another client is waiting for it, that writeback is not throttled,
+except that a pass already waiting for the congestion to clear when the
+recall comes in carries on only once it has. On a mount with nocto, the
+delegation is returned without waiting. Data that the client is still
+gathering into a WRITE is not counted, and O_DIRECT writes are neither
+counted nor throttled. Writeback of a single page that the client starts
+itself, for example before it reads the page, writes to it through
+another open file, or releases it, is counted but never waits. A value
+of 0 makes each writer wait after every WRITE until all WRITEs in flight
+to that server have completed. If one folio of the page cache needs
+several WRITEs, because it is larger than wsize, the writer waits only
+after the last of them. fsync(), close() and sync() don't wait after the
+last WRITE they send, since they go on to wait for their own WRITEs
+instead, but they can wait just before it, if that WRITE finishes a
+folio whose earlier WRITEs found the server congested. On a mount with
+write=eager, write() starts writeback of the data it wrote and does not
+wait for it, so that writeback waits after its last WRITE as well. On
+such a mount, fsync() and close() do too, if they send any WRITEs. Since
+integrity writeback sends its last WRITE without waiting, enough fsync()
+callers writing small files can keep a server congested, so fsync(),
+close() and sync(), and write() on a write=eager mount, wait at most a
+second at a time before they send another WRITE.
 
 All mounts of one server that use the same server address, NFS version
 and minor version, transport protocol, network namespace and transport
diff --git a/fs/nfs/delegation.c b/fs/nfs/delegation.c
index 0c1172830349..0b67b3b0807d 100644
--- a/fs/nfs/delegation.c
+++ b/fs/nfs/delegation.c
@@ -294,13 +294,12 @@ static void nfs_delegation_reset_return_clock(struct nfs_delegation *delegation)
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
@@ -309,8 +308,7 @@ void nfs_inode_reclaim_delegation(struct inode *inode, const struct cred *cred,
 	delegation = rcu_dereference(NFS_I(inode)->delegation);
 	if (!delegation) {
 		rcu_read_unlock();
-		nfs_inode_set_delegation(inode, cred, type, stateid,
-					 pagemod_limit, deleg_type);
+		nfs_inode_set_delegation(inode, cred, type, stateid, deleg_type);
 		return;
 	}
 
@@ -322,7 +320,6 @@ void nfs_inode_reclaim_delegation(struct inode *inode, const struct cred *cred,
 	spin_lock(&delegation->lock);
 	nfs4_stateid_copy(&delegation->stateid, stateid);
 	delegation->type = type;
-	delegation->pagemod_limit = pagemod_limit;
 	/*
 	 * The server compares the change attribute in a CB_GETATTR reply
 	 * with its own at the time it granted this reclaim, which the
@@ -514,7 +511,6 @@ nfs_update_inplace_delegation(struct nfs_server *server,
 		delegation->stateid.seqid = update->stateid.seqid;
 		smp_wmb();
 		delegation->type = update->type;
-		delegation->pagemod_limit = update->pagemod_limit;
 		if (test_bit(NFS_DELEGATION_REVOKED, &delegation->flags)) {
 			delegation->change_attr = update->change_attr;
 			nfs_update_delegation_cred(delegation, update->cred);
@@ -533,14 +529,13 @@ nfs_update_inplace_delegation(struct nfs_server *server,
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
@@ -558,7 +553,6 @@ int nfs_inode_set_delegation(struct inode *inode, const struct cred *cred,
 	nfs4_stateid_copy(&delegation->stateid, stateid);
 	refcount_set(&delegation->refcount, 1);
 	delegation->type = type;
-	delegation->pagemod_limit = pagemod_limit;
 	delegation->change_attr = inode_peek_iversion_raw(inode);
 	delegation->cred = get_cred(cred);
 	delegation->inode = inode;
@@ -2205,31 +2199,6 @@ bool nfs4_delegation_defer_close(struct inode *inode)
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
index 459ecc33a2ea..908fcc00a4f4 100644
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
@@ -54,10 +53,10 @@ enum {
 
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
@@ -100,7 +99,6 @@ void nfs_mark_delegation_referenced(struct nfs_delegation *delegation);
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


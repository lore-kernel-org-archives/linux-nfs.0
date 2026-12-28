Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465934;
	b=1AmuXqVKgtoZJ/jqnevvdEp+zPoQ/tyY4qaR3plO6al9r0gXvLtHGSp90m/nGBZMwJIW
	 uBviomxkx7fP2Jv5QfNlIm4asOFKXeZQIENVeSn1wPHkB1HKUovGfjD/TEZUy+FORfNk2
	 WdlujLa+smVtqFR98rq3d9PoVN1/xZ2+rz3WahjUOPLhA91EraNwWU8Scw5HVyDDNP3oi
	 SinEXEBOvKRIwsaPno32mcA70hzrPCxZA98gLwgbCQ5msZIaqy7wi4S2yvUbxvau40Ffn
	 GDnsVBfifOdeH4PJpa+tkdisFK40+kPUF17DHW7sum+2ga+KJG52f5hETs+IgB+RAJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465934;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K8pzSrhWnt2TcBcXuML0Y2b210aEGhmp1rWPjfGlIdA=;
	b=ICyjUPGmQRVRPOK06DhYkf4GtKSRUiRryWYWOlSh0N5iIfNw3I3B3j1DvqXN5PdDaV9M
	 omtlS0eFVBvl9zvmk4FxCVAKpTSX8068VCA4I2TR3lk2Pe1h79UDh5DKBziBcwHJZBaPm
	 hswDb3t7BcBtdAY8oPWFoz1FqyK/mLkmEJTlHkHqLjzR48JuYH1/AG+EYGBjLp17XYicJ
	 +jd7f13WUttOppfRwt7/TAQ8Aoe0EU6C8T+NXFTak4SNrRwsj6EJWchIvSZUeLk5LYNV5
	 4GghWPsIJjwILV5zKx7w2DkvKPAp75f6cCaWwr1WoM43gdwht94Qy7aoqnndL2Xl16Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lx5TEwLf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE1DC606A31F
	for <linux-nfs@vger.kernel.org>; Mon, 28 Dec 2026 13:52:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lx5TEwLf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 589211F000D9;
	Mon, 28 Dec 2026 13:52:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798465934;
	bh=K8pzSrhWnt2TcBcXuML0Y2b210aEGhmp1rWPjfGlIdA=;
	h=From:To:Cc:Subject:Date;
	b=lx5TEwLfDkSLaVChidM8yEWs1PdWJHahzPgNoW7mGhdFt+n3zKqvvk7I3qtcvvZeV
	 7tGR6ILwkUCLkZy5oeiXP5a9MsBSgmLeUUmJ5awezpXdGzVxLqieQ4MkW5cWiR6bUb
	 ssAasQc6xXWo3tXz/i1YHTV3WKmxMIlWyKvd0laDA1dxodwj9mz9BEELMJB3GNO0vj
	 jM7tgbuVLnXhoRtYuDKkG5eFtjjfv1Obntaa4pO/uXVaflzQNc4ca2qMRwygGpyPV/
	 W8YdmzbbPdQ25wmhcj0j+1hAeDdRSVUC+lMqhWhqjA/kX+/GCbm5Kf9maiUNJBCQq4
	 41Oe+tjcaASFg==
From: Zorro Lang <zlang@kernel.org>
To: linux-nfs@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Subject: [PATCH v2] NFSD: Require at least two slots for new NFSv4.1+ sessions
Date: Mon, 28 Dec 2026 21:52:11 +0800
Message-ID: <20261228135211.2799814-1-zlang@kernel.org>
X-Mailer: git-send-email 2.52.1
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A single-slot forechannel session leaves no room for concurrent
state recovery: a single OPEN blocked in __wait_on_freeing_inode()
while holding the only slot can deadlock an eviction-time DELEGRETURN
trying to free that same inode.

Even with the session slot shrinker removed, a new forechannel
session can still end up with a single slot when nfsd runs with one
thread, when a client requests ca_maxrequests == 1, or when memory
pressure in alloc_session() trims a new session down to one slot.

Require at least NFSD_MIN_SLOTS_PER_SESSION (2) slots for every new
forechannel session:

 * Raise any ca_maxrequests below the minimum up to it rather than
   rejecting the request.  RFC 8881 Section 18.36.3 permits the
   server to change the forechannel ca_maxrequests value in either
   direction (only the backchannel value is fixed), and the client
   sizes its slot table from the value returned in the CREATE_SESSION
   reply.  A request for zero slots is raised the same way; the RFC
   defines no error condition for it.
 * Floor the svc_serv_maxthreads() ceiling at 2 so a single-threaded
   nfsd does not clamp valid clients down to one slot.
 * Allocate the mandatory slots in alloc_session() without
   __GFP_NORETRY, failing session creation if they can't be obtained.

This is a mitigation rather than a root-cause fix: K concurrent OPENs
can still exhaust a K-slot session, as fstests generic/795 reproduces
even with a 2-slot session on a single-threaded nfsd.  The underlying
client-side synchronous eviction DELEGRETURN is being addressed
separately.

Backchannel sessions are unaffected.

Suggested-by: Chuck Lever <cel@kernel.org>
Link: https://lore.kernel.org/linux-nfs/5697cd18-23fe-46ff-8bae-1b594dd39f23@app.fastmail.com/
Signed-off-by: Zorro Lang <zlang@kernel.org>
---

Changes since v1:
 * Raise ca->maxreqs below 2 via clamp_t(u32, ...) instead of rejecting
   with NFS4ERR_TOOSMALL, per RFC 8881 Section 18.36.3 (Chuck Lever).
 * Document the ca_maxrequests == 0 edge case (also raised to 2; the
   RFC defines no error condition for it and permits the server to
   use a different value) and clarify that this change is a
   mitigation rather than a full fix for generic/795.
 * Keep the alloc_session() mandatory allocation for the first two
   slots unchanged so memory pressure cannot drop a new session back
   to 1 slot.

Testing (v2), on a Fedora Rawhide VM running nfsd-testing plus this
patch and its companion client patch:

 * pynfs nfs4.1: min_slots boundary cases (CSESS30/31/33) 3/3 PASS
   (one-slot and zero-slot requests are granted at least 2 slots with
   NFS4_OK; a two-slot request is granted exactly 2).  "all":
   245/245 PASS, 0 skipped/failed/warned (round-1 baseline was 244;
   the extra case is the backchannel test added to pynfs after
   round 1).
 * Client mount with max_session_slots=1 against the patched nfsd:
   the mount succeeds, basic write/read I/O works, and umount is
   clean.  A tshark capture shows the client requests 1 forechannel
   slot and the server grants 2 with NFS4_OK; the backchannel value
   is unchanged.  dmesg is clean and no nfs_client is leaked.
 * xfstests: ran "-g auto" over local NFSv4.2 (default
   max_session_slots=64); no regressions compared to unpatched
   nfsd-testing branch.

Thanks,
Zorro

 fs/nfsd/nfs4state.c | 43 ++++++++++++++++++++++++++++++++++++-------
 fs/nfsd/state.h     |  2 ++
 2 files changed, 38 insertions(+), 7 deletions(-)

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 5e589d00da0b..76b47073d53f 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -2448,11 +2448,21 @@ static struct nfsd4_session *alloc_session(struct nfsd4_channel_attrs *fattrs,
 		return NULL;
 	xa_init(&new->se_slots);
 
-	slot = nfsd4_alloc_slot(fattrs, 0, GFP_KERNEL);
-	if (!slot || xa_is_err(xa_store(&new->se_slots, 0, slot, GFP_KERNEL)))
-		goto out_free;
+	/*
+	 * The first NFSD_MIN_SLOTS_PER_SESSION slots are mandatory: a
+	 * session with fewer can deadlock state-recovery RPCs.  Allocate
+	 * them without __GFP_NORETRY and fail the whole session if one
+	 * cannot be had, so that memory pressure cannot trim a new
+	 * session below the minimum slot count.
+	 */
+	for (i = 0; i < NFSD_MIN_SLOTS_PER_SESSION; i++) {
+		slot = nfsd4_alloc_slot(fattrs, i, GFP_KERNEL);
+		if (!slot ||
+		    xa_is_err(xa_store(&new->se_slots, i, slot, GFP_KERNEL)))
+			goto out_free;
+	}
 
-	for (i = 1; i < numslots; i++) {
+	for (; i < numslots; i++) {
 		const gfp_t gfp = GFP_KERNEL | __GFP_NORETRY | __GFP_NOWARN;
 		slot = nfsd4_alloc_slot(fattrs, i, gfp);
 		if (!slot)
@@ -2471,6 +2481,8 @@ static struct nfsd4_session *alloc_session(struct nfsd4_channel_attrs *fattrs,
 	return new;
 out_free:
 	kfree(slot);
+	while (i-- > 0)
+		kfree(xa_load(&new->se_slots, i));
 	xa_destroy(&new->se_slots);
 	kfree(new);
 	return NULL;
@@ -4676,6 +4688,7 @@ nfsd4_replay_create_session(struct nfsd4_create_session *cr_ses,
 static __be32 check_forechannel_attrs(struct nfsd4_channel_attrs *ca, struct nfsd_net *nn)
 {
 	u32 maxrpc = nn->nfsd_serv->sv_max_mesg;
+	u32 maxslots;
 
 	if (ca->maxreq_sz < NFSD_MIN_REQ_HDR_SEQ_SZ)
 		return nfserr_toosmall;
@@ -4687,9 +4700,25 @@ static __be32 check_forechannel_attrs(struct nfsd4_channel_attrs *ca, struct nfs
 	ca->maxops = min_t(u32, ca->maxops, NFSD_MAX_OPS_PER_COMPOUND);
 	ca->maxresp_cached = min_t(u32, ca->maxresp_cached,
 			NFSD_SLOT_CACHE_SIZE + NFSD_MIN_HDR_SEQ_SZ);
-	/* The same ceiling bounds slot table growth in nfsd4_sequence(). */
-	ca->maxreqs = min3(ca->maxreqs, NFSD_MAX_SLOTS_PER_SESSION,
-			   svc_serv_maxthreads(nn->nfsd_serv));
+	/*
+	 * A single forechannel slot can deadlock state-recovery RPCs, so
+	 * raise requests for fewer than NFSD_MIN_SLOTS_PER_SESSION slots
+	 * up to the minimum.  RFC 8881 Section 18.36.3 permits the server
+	 * to change the forechannel ca_maxrequests value in either
+	 * direction (only the backchannel value is fixed), so this is not
+	 * an error case; the client sizes its slot table from the value
+	 * returned in the CREATE_SESSION reply.
+	 *
+	 * The thread-count ceiling bounds slot table growth in
+	 * nfsd4_sequence().  Floor it at NFSD_MIN_SLOTS_PER_SESSION as
+	 * well so that a single-threaded nfsd cannot clamp a new session
+	 * below the minimum.
+	 */
+	maxslots = clamp_t(u32, svc_serv_maxthreads(nn->nfsd_serv),
+			   NFSD_MIN_SLOTS_PER_SESSION,
+			   NFSD_MAX_SLOTS_PER_SESSION);
+	ca->maxreqs = clamp_t(u32, ca->maxreqs, NFSD_MIN_SLOTS_PER_SESSION,
+			      maxslots);
 
 	return nfs_ok;
 }
diff --git a/fs/nfsd/state.h b/fs/nfsd/state.h
index e6def89366f1..60bfd4380082 100644
--- a/fs/nfsd/state.h
+++ b/fs/nfsd/state.h
@@ -395,6 +395,8 @@ static inline struct nfs4_delegation *delegstateid(struct nfs4_stid *s)
  * A large number can be needed to get good throughput on high-latency servers.
  */
 #define NFSD_MAX_SLOTS_PER_SESSION	2048
+/* Minimum number of forechannel slots per session */
+#define NFSD_MIN_SLOTS_PER_SESSION	2
 /* Maximum  session per slot cache size */
 #define NFSD_SLOT_CACHE_SIZE		2048
 /* Maximum number of NFSD_SLOT_CACHE_SIZE slots per session */
-- 
2.52.1


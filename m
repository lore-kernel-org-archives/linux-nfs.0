Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798281029;
	b=Ie88qN6qT/IYMvO816vznIpZtXvG27kXmt1b3iu28chdb9o8cjkmi+4C/fW1z0FieUMe
	 8fYvct51+SwXM140x9R6eeiVKlHa9QSpg3Q0rs/C4MMv4jL7qbs70CDw0+m46136bHmbO
	 kVsfy5VQfJpcQviKvWaIuWjv+EOu7N9okLbq+H7v0twAvGGA3+Jzka1GM1QgtsV7fOxCm
	 RRvaJz263xsY6btzU4T0KQGDQIGXrVL1jbs1SdwcmgS1fnuKkPDooxbRk1qHip9jQe0jn
	 vdTTtBc3bQyN2YhIxKEZ6AFJUrtkSKb4DGicMBN1mzdkFqQ5PwzlzcNVQ6jfjfR/gQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798281029;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TugANiAjW7dzZ+uql7Z3U1Ib/oTjqzxJLjuIHREzthY=;
	b=S6mKUj7K6KzFmfc1ampSmr0vbP5hfYJY+qbbmW/t/DYW0tLhoS5jUpM637P3jMWAIs/4
	 1UTHnfEbQGyx9fTtteqgmw2X3cfVs8VUCJJMr4weqew11c5qSYnkIhU0tp/TRcfeh+Y/d
	 0vd8fVXfeClY7fYRTwEy/qEsUCVhwiLvIZSQJgI2tiIDh6Qnn+N8cxk9AEWRMzk3lcDam
	 48rpVVe7pgDY/ERpro747m0ss0zIzT7qrc2oiZdOBhMLxHGL31Z+KfFUjrGauVWhpiRtc
	 xTtDzdS7IB7ILXG6vrML4Lcb0lbo/+O7dsLNffJwEckvncWsIVbFKuoZpnoSBwWdYHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z5DC1zr+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F31D606A31F
	for <linux-nfs@vger.kernel.org>; Sat, 26 Dec 2026 10:30:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z5DC1zr+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 230AF1F000DA;
	Sat, 26 Dec 2026 10:30:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798281029;
	bh=TugANiAjW7dzZ+uql7Z3U1Ib/oTjqzxJLjuIHREzthY=;
	h=From:To:Cc:Subject:Date;
	b=Z5DC1zr+nRy4vBjmevgJxzFtL8cDXhthpcQuEQ8DJyGgahoynQ5S68SNetikFL/WP
	 u3Kge0NJJePmHI/JNQipw7n3/wkx+cpquoj0YNILMmEJH+xr7zQiVYJP365qXS6gJI
	 CjW3kit/Wwj31yIErJ+yS5bZXAggC4yd/3N0nlzaQkXyayjnDzJ/FCNpCy9ySWHB20
	 g+skBNr9sw+aOGSaXTgyScxLMnoL7/+txILlrRcoj8O2MurCa9IExaDkhTi5zIdz/v
	 JrubhM1Bjoh8BRkcv7uKyPl6CB0w4i0lJbo/4zfmMpzpLyizG3b/s56KzmZo+kJ9Sx
	 kxeBOKEKpxukg==
From: Zorro Lang <zlang@kernel.org>
To: linux-nfs@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Subject: [PATCH] NFSD: Require at least two slots for new NFSv4.1+ sessions
Date: Sat, 26 Dec 2026 18:30:25 +0800
Message-ID: <20261226103025.1987656-1-zlang@kernel.org>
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
thread, when a client requests ca_maxrequests == 1, or under memory
pressure in alloc_session().

Require at least NFSD_MIN_SLOTS_PER_SESSION (2) slots for every new
forechannel session:

 * Reject ca_maxrequests < 2 with NFS4ERR_TOOSMALL (RFC 8881 Section
   18.36.3 forbids granting more slots than requested).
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

For the motivation behind this patch, see the Link in the commit log.
This patch has been tested on a Fedora Rawhide VM running nfsd-testing
kernel plus this patch:

 * pynfs NFSv4.1 "all": 244/244 PASS both with and without this
   patch (no regressions).
 * Boundary cases (custom pynfs cases): CREATE_SESSION with a
   forechannel ca_maxrequests=1 returns NFS4ERR_TOOSMALL with the
   patch and NFS4_OK without it; ca_maxrequests=2 is granted two
   slots either way; a single backchannel slot is accepted either
   way.
 * tshark capture with a single-threaded nfsd (threads=1) and a
   stock NFSv4.2 client mount: the CREATE_SESSION reply grants
   max reqs: 2 with the patch, and max reqs: 1 without it.
 * Full xfstests regression with this patch applied: local_v42
   -g auto (generic/795 and generic/155 excluded), localio on and
   off, no regressions against the known-issues baseline.

Also observed while testing: a stock client mounting with
max_session_slots=1 hangs in nfs_wait_client_init_complete() when
the server returns NFS4ERR_TOOSMALL. I've sent a separate client
patch to address it, feel free to check:

  https://lore.kernel.org/linux-nfs/20261226102249.1985753-1-zlang@kernel.org/T/#u
  [PATCH] NFSv4: fail cleanly when the server rejects a too-small session

Thanks,
Zorro

 fs/nfsd/nfs4state.c | 40 +++++++++++++++++++++++++++++++++-------
 fs/nfsd/state.h     |  2 ++
 2 files changed, 35 insertions(+), 7 deletions(-)

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 5e589d00da0b..7b87c63bf919 100644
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
@@ -4676,20 +4688,34 @@ nfsd4_replay_create_session(struct nfsd4_create_session *cr_ses,
 static __be32 check_forechannel_attrs(struct nfsd4_channel_attrs *ca, struct nfsd_net *nn)
 {
 	u32 maxrpc = nn->nfsd_serv->sv_max_mesg;
+	u32 maxslots;
 
 	if (ca->maxreq_sz < NFSD_MIN_REQ_HDR_SEQ_SZ)
 		return nfserr_toosmall;
 	if (ca->maxresp_sz < NFSD_MIN_RESP_HDR_SEQ_SZ)
 		return nfserr_toosmall;
+	/*
+	 * A single forechannel slot can deadlock state-recovery RPCs.
+	 * RFC 8881 Section 18.36.3 forbids granting more slots than the
+	 * client requested, so reject the request rather than bump it up.
+	 */
+	if (ca->maxreqs < NFSD_MIN_SLOTS_PER_SESSION)
+		return nfserr_toosmall;
 	ca->headerpadsz = 0;
 	ca->maxreq_sz = min_t(u32, ca->maxreq_sz, maxrpc);
 	ca->maxresp_sz = min_t(u32, ca->maxresp_sz, maxrpc);
 	ca->maxops = min_t(u32, ca->maxops, NFSD_MAX_OPS_PER_COMPOUND);
 	ca->maxresp_cached = min_t(u32, ca->maxresp_cached,
 			NFSD_SLOT_CACHE_SIZE + NFSD_MIN_HDR_SEQ_SZ);
-	/* The same ceiling bounds slot table growth in nfsd4_sequence(). */
-	ca->maxreqs = min3(ca->maxreqs, NFSD_MAX_SLOTS_PER_SESSION,
-			   svc_serv_maxthreads(nn->nfsd_serv));
+	/*
+	 * The same ceiling bounds slot table growth in nfsd4_sequence().
+	 * Floor it at NFSD_MIN_SLOTS_PER_SESSION so that a single-threaded
+	 * nfsd cannot clamp a new session below the minimum.
+	 */
+	maxslots = clamp_t(u32, svc_serv_maxthreads(nn->nfsd_serv),
+			   NFSD_MIN_SLOTS_PER_SESSION,
+			   NFSD_MAX_SLOTS_PER_SESSION);
+	ca->maxreqs = min(ca->maxreqs, maxslots);
 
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


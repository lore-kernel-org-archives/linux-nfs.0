Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119769;
	b=rkkj8c5bpgNLNB2shcIIbsfWU99hbWft7ACyaded+sKP/bKxDkHVfMgtUdGv8z4bPmuA
	 bglwuQ7WCdLhR+kWpK3jbPIRoZWF5Ut/cuj8vPshSH/UK4SuZfSJJkwtEAiiu3hILUCY3
	 xYa02FUoTeg5XP1Mi0ewCUZf2Gw1RskyGZpzwgbaPX4QAbjGB6adiFeO5krjF5ML8zgkT
	 zQprXw/YJnCXvbcCC6TynMXgJMoECxaFOdQtD+aUVHvja8gtKG0iZmf/8SqsIyZSSpggf
	 03eTnAVkwm8KP0VM0WgPgv/lxhHWxiFMbHOdgdn8t8ta32EP+qAyoq5UBLeIIDtJMMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119769;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nDyzwCmsGhIdA6PdHQFGXsWW6v5I6SG51rWWcV89Bt0=;
	b=dj4nkQ/BQryOcEC7yzIg8HPJI13gkaN/HKDpTgNJCfwQrRrkwhOoHvFfX0slgXbVkxGb
	 pnGlSEKl85ocrgkJX+M3LvkrwrkONXqP/iLoRhCk1HBCVIBgN6QzrROZNL/FkTfskOVGm
	 P8ZVUfaxY2qtqKQbcrH98UEgPubN5pIW16t3a0uoAd6L3rdaGWaUP/HNTdp/2QUBHxe6l
	 tIDLUhWT1DamPymsd/Q/X565OOKdn79LsSpLXnw7CHUoFDRF7hXcE1dfuflrkiim0tqdb
	 dmo/EDMilODlsjtLDlsxRH92srXcub1wXbIFZeoPB7eSV65N1vvDbiJDHd+pxhfThdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTXJwWUg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F898606A31A
	for <linux-nfs@vger.kernel.org>; Thu, 24 Dec 2026 13:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTXJwWUg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11AA71F000DC;
	Thu, 24 Dec 2026 13:42:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798119769;
	bh=nDyzwCmsGhIdA6PdHQFGXsWW6v5I6SG51rWWcV89Bt0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PTXJwWUg/U/M29C06jOO01dCuDGD9F2lYbcRrC9HPBWBQH8mQMcRvLzpZLuOeNF5t
	 r5QUSrAVGUWnLomzjLnplpFxW3XaMpnCjgCbPAHL1ZifCME/pHElhRFa8MaFqvI+Cg
	 HmBymhQk/l/AhGJJEvFaSJBFZysCnIYfGpS5xkiRp95Sdj35/xtWEeNCpDuv3tH2/0
	 nh7b2Gs/yT+BWeSXzrw89k1pEbi5O8NQlyU+ANe4Ec1K7Fbi+XpXdApPoaFnpmgkYy
	 cpNT9hhg65vx9o9Kd4xNvy+eeuvbeUxm58Z4r3DocV6zXuCh7h1XZuJ1W/1sDEcnZ3
	 T4XV8qtxUSRpg==
From: Zorro Lang <zlang@kernel.org>
To: linux-nfs@vger.kernel.org
Cc: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Subject: [PATCH 2/2] nfsd: keep a two-slot floor when the session slot shrinker runs
Date: Thu, 24 Dec 2026 21:42:38 +0800
Message-ID: <20261224134238.1266498-3-zlang@kernel.org>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261224134238.1266498-1-zlang@kernel.org>
References: <20261224134238.1266498-1-zlang@kernel.org>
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

The shrinker currently lets the target maxslots drop to a single
slot ("Retain one slot so the session can make forward progress").
A single slot can deadlock state-recovery RPCs: the client's
eviction-time DELEGRETURN needs a slot while an OPEN holds the last
one and is blocked on an inode the reclaim pass is evicting
(__wait_on_freeing_inode).  generic/795 on a localhost NFSv4.2 mount
with periodic drop_caches reproduces the deadlock 100% of the time
within 2-4 minutes once the session is shrunk to max_slotid=0.

Keep NFSD_SLOT_SHRINK_FLOOR (2) slots per session instead, and make
the shrinker count callback use the same floor so scan does not spin
on unreclaimable slots.  This is a mitigation, not a root-cause fix:
K concurrent OPENs can still deadlock with a floor of K; the
client-side fix is in the eviction path.

Signed-off-by: Zorro Lang <zlang@kernel.org>
---

This patch targets the nfsd tree (fs/nfsd/) and is independent of the
NFSv4 client fix (1/2).

Tested: this patch alone with an unpatched client: 23 minutes of the
generic/795 workload with drop_caches, 0 freezes; both patches
together: 20 minutes, 0 freezes. Two localhost NFSv4.2 fstests auto-group
runs on the patched kernel showed no regressions compared to the
unpatched baseline (see the cover letter for the full comparison).

Thanks,
Zorro

 fs/nfsd/nfs4state.c | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 4795d4072481..c021e57a3689 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -2341,6 +2341,15 @@ free_session_slots(struct nfsd4_session *ses, int from)
 	}
 }
 
+/*
+ * Keep at least this many target slots per session: a single slot can
+ * deadlock state-recovery RPCs (e.g. the client's eviction-time
+ * DELEGRETURN) against an OPEN that holds the last slot while waiting
+ * on an inode being reclaimed.  This is a mitigation, not a root-cause
+ * fix -- the client-side fix belongs in the eviction path.
+ */
+#define NFSD_SLOT_SHRINK_FLOOR	2
+
 /*
  * This interface can be used by a shrinker to reduce the target max-slots
  * for a session so that some slots can eventually be freed.
@@ -2356,11 +2365,13 @@ reduce_session_slots(struct nfsd4_session *ses, int dec)
 					  nfsd_net_id);
 	int ret = 0;
 
-	if (ses->se_target_maxslots <= 1)
+	if (ses->se_target_maxslots <= NFSD_SLOT_SHRINK_FLOOR)
 		return ret;
 	if (!spin_trylock(&nn->client_lock))
 		return ret;
-	ret = min(dec, ses->se_target_maxslots-1);
+	if (ses->se_target_maxslots <= NFSD_SLOT_SHRINK_FLOOR)
+		goto out_unlock;
+	ret = min(dec, ses->se_target_maxslots - NFSD_SLOT_SHRINK_FLOOR);
 	ses->se_target_maxslots -= ret;
 	atomic_sub(ret, &nfsd_total_target_slots);
 	ses->se_slot_gen += 1;
@@ -2372,6 +2383,7 @@ reduce_session_slots(struct nfsd4_session *ses, int dec)
 			slot->sl_generation = 0;
 		}
 	}
+out_unlock:
 	spin_unlock(&nn->client_lock);
 	return ret;
 }
@@ -2565,12 +2577,13 @@ nfsd_slot_shrinker_count(struct shrinker *s, struct shrink_control *sc)
 	int count;
 
 	/*
-	 * To prevent session deadlock, one slot of each session (slot 0)
-	 * is not reclaimable while the session is active. Thus the number
-	 * of sessions is subtracted from the total number of target slots.
+	 * To prevent session deadlock, NFSD_SLOT_SHRINK_FLOOR slots of
+	 * each session are not reclaimable while the session is active.
+	 * Thus NFSD_SLOT_SHRINK_FLOOR times the number of sessions is
+	 * subtracted from the total number of target slots.
 	 */
 	count = atomic_read(&nfsd_total_target_slots) -
-		atomic_read(&nfsd_total_sessions);
+		NFSD_SLOT_SHRINK_FLOOR * atomic_read(&nfsd_total_sessions);
 
 	return count > 0 ? count : SHRINK_EMPTY;
 }
-- 
2.52.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871196;
	b=tRoW3aeYgrljaSFbtUK0AX2HRxsNozUfSTlQLu7+aqkP32ZxXcZNa9/YSb/bpOPlM43+
	 i11IXA4FzlnMeeXuekH/UtwtiAW4NiCk/klCxvh5p3ncscdUwWjxOzF9cBIhXOZC5BjQf
	 Vf2WJCtXYVl3I1t3jnf+z5yJh8dzbisU7L19SaJm9zbv6JB+W9dviJH/2x9kp65Bj0gAG
	 rmPuGclbHJLSt78zFOg/5002S6ZgdXkd9EIbNVQDaNNMZo/QPzFdQVI0XhdofuUIy2OjC
	 w+eYK6MuZ41fKGy9Xk0/eqozCai8h4bllGpWxo83M3zx1bfrje1iiuV3KlUCeKzDKLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871196;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3Ihjafsw0bLZ1P0r7srSi/5eOYvZG08JPuPfMDGEhmw=;
	b=0O2M3W1SIdFvHJ905Nui//wl0kfPXvo93ye+s7jtQeiWTRckQ5aVagPsiNQkjvIBtmW0
	 4XA1aoZjkIPuJSSfsFCAJUwmvGJKMF5E1926WgNxzEhnF1rLlxR2KQ033od2sngnmDqz8
	 54lh7DjCSBOdMIIpv9503cKiixfC0UjX7tOfPzh/CWpNM/jCSHbVrLgAb1zAZ7SP4vAos
	 xpkVEaeQj7LMtNVQFsBqqx/1pTrTNR1DgyZ2XeDpHGduJO0W4DiJ/O/lrQ0pWBVHyF2xY
	 FUIEWckEeqWceeVXgM5K4ba3VHCOa2hXOYisf2KQhoiLkpEJ0AfdN77q23G7lKpgQ4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgQP4wM1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39046606A31A
	for <linux-nfs@vger.kernel.org>; Mon, 21 Dec 2026 16:39:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgQP4wM1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 703E91F000DA;
	Mon, 21 Dec 2026 16:39:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797871196;
	bh=3Ihjafsw0bLZ1P0r7srSi/5eOYvZG08JPuPfMDGEhmw=;
	h=From:To:Cc:Subject:Date;
	b=hgQP4wM18dW7FOgyqXSE/3q95ThbFJ3eLKcchYdYVSD4Y2CW+7jh8kWeCBzohVsOo
	 LbFU/QFSwyT11Vqflbxx1PJEpuAshRZQpvHGBqpI6NzaMQqOKonQ0EiKMP+BNd+PEF
	 O04JHOZAxqEcRkGr6XbMWDlq3Jw10kD1gCU/UJD42yBsF+oxZ+1dtFRA04hfdNDZpH
	 pU3tD4EWctLbIfkRuW7zW5rBHd1m0PsFpz9kwFzQCbe+XeQY4scHlTweoTsvkNLy6X
	 2GsNwdEGgqyzFKsUlxHQPqBu8yh11RMaXk6zvT396nReEHFyjY4IUJw8+eZI9M0kJj
	 gwu2gyaV0bruQ==
From: Chuck Lever <cel@kernel.org>
To: NeilBrown <neil@brown.name>,
	Jeff Layton <jlayton@kernel.org>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <dai.ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>
Cc: <linux-nfs@vger.kernel.org>
Subject: [PATCH] NFSD: Mark the lockless accesses to fi_fds[]
Date: Mon, 21 Dec 2026 11:39:54 -0500
Message-ID: <20261221163954.100799-1-cel@kernel.org>
X-Mailer: git-send-email 2.56.1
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

nfsd4_check_conflicting_opens() loads fi_fds[O_WRONLY] and
fi_fds[O_RDWR] without holding fi_lock. __nfs4_file_put_access()
and nfs4_get_vfs_file() store to the same two slots under fi_lock,
so the loads race with the stores. Both sides use plain C accesses.
KCSAN reports such a pair as a data race, and the compiler may tear
or repeat a plain access. No misbehavior has been observed.

Use READ_ONCE() for the two lockless loads and WRITE_ONCE() for the
stores that race with them. swap() cannot carry the annotation, so
open-code the two clears in __nfs4_file_put_access(). Leave the
store in nfsd4_add_rdaccess_to_wrdeleg() unmarked, because every
load of fi_fds[O_RDONLY] holds fi_lock.

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfs4state.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

This follows up on today's patch from wangyang
<wangyang25@otcaix.iscas.ac.cn>.

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index c9bcd3334627..fb5820b3d745 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -845,12 +845,15 @@ static void __nfs4_file_put_access(struct nfs4_file *fp, int oflag)
 	might_lock(&fp->fi_lock);
 
 	if (atomic_dec_and_lock(&fp->fi_access[oflag], &fp->fi_lock)) {
-		struct nfsd_file *f1 = NULL;
+		struct nfsd_file *f1;
 		struct nfsd_file *f2 = NULL;
 
-		swap(f1, fp->fi_fds[oflag]);
-		if (atomic_read(&fp->fi_access[1 - oflag]) == 0)
-			swap(f2, fp->fi_fds[O_RDWR]);
+		f1 = fp->fi_fds[oflag];
+		WRITE_ONCE(fp->fi_fds[oflag], NULL);
+		if (atomic_read(&fp->fi_access[1 - oflag]) == 0) {
+			f2 = fp->fi_fds[O_RDWR];
+			WRITE_ONCE(fp->fi_fds[O_RDWR], NULL);
+		}
 		spin_unlock(&fp->fi_lock);
 		if (f1)
 			nfsd_file_put(f1);
@@ -6882,7 +6885,7 @@ static __be32 nfs4_get_vfs_file(struct svc_rqst *rqstp, struct nfs4_file *fp,
 
 		spin_lock(&fp->fi_lock);
 		if (!fp->fi_fds[oflag]) {
-			fp->fi_fds[oflag] = nf;
+			WRITE_ONCE(fp->fi_fds[oflag], nf);
 			nf = NULL;
 		}
 	}
@@ -7015,9 +7018,9 @@ static int nfsd4_check_conflicting_opens(struct nfs4_client *clp,
 	 */
 	smp_rmb();
 
-	if (fp->fi_fds[O_WRONLY])
+	if (READ_ONCE(fp->fi_fds[O_WRONLY]))
 		writes--;
-	if (fp->fi_fds[O_RDWR])
+	if (READ_ONCE(fp->fi_fds[O_RDWR]))
 		writes--;
 	if (writes > 0)
 		return -EAGAIN; /* There may be non-NFSv4 writers */
-- 
2.56.1


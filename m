Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693572;
	b=K9s1VhBj+DuhoZtw6Py8A1t2m9YEneMSMFb2nxutfoc65e3TChdcehuOUE+TOAfAC6UO
	 AewfYYYWJEFmA39mC9yGwDprAulDIle8iE2WH1VzXiaVTdApLgRnszPRMmoyZHKsY7Bm+
	 TL9hzFDz2sqBVGYy9cAbvoP1qnMj5UF8WBdacaettFvVfPxFMCzk7LdTPvze2OErUGO3o
	 sOqWvjrttSU8l0oHro9gA87g0qILtlV92AW02627IAPDLs9V36UnsHTEP17484Ma73SFS
	 IUBZ42H17IoFJjjWy8hsaXuDthoDaChRwPLU8iBxiL9QW8UbRgffvP/80E8MZPZEkcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693572;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HfepP1zgVNUdz+92I0ug9rj1xgW+nDa4B5od6/Z25R4=;
	b=I6lwMvRpQ8hbLh6KJnPLS0vIEKvT2TXy6dAQ1YYzTXfsrQ3rZRzoJ06lwOp0gHnn/Es4
	 T3NwYuKHZeN5GeAixZiOUHY24yqS9IHy5pTQ0VybuY9elW9PIV1KLx6M0afWfhDTIm9Aa
	 X0ulFpFOkx5n9O5WdQ5dk3L6hcWEafRYrdWx/2G7YqUrZUUwdVsZcVuhjeiG1B4XL4CrE
	 ZdFfGLVryhPfwEZ46Q08jHPwqN7y20OKvHmZd2H3iR50MJOMpIBlpvi9rqlHqyfQ4z304
	 ix5XUVMCEJ6aUzPzA711nJMMNwvJul0SIO+xSVF1x/Dm/TSDORVhm9ObACgdstCimIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ka2qLltR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1040606A332
	for <linux-nfs@vger.kernel.org>; Sat, 19 Dec 2026 15:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ka2qLltR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FEAE1F000DB;
	Sat, 19 Dec 2026 15:19:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797693572;
	bh=HfepP1zgVNUdz+92I0ug9rj1xgW+nDa4B5od6/Z25R4=;
	h=From:To:Cc:Subject:Date;
	b=ka2qLltRUuD1Mk0UvfG45r+GA+c2cefqO+/6qyF1me3zFyyYNUz2pBzDinIignDBj
	 gS4AXOl0iWMy3pDK/thh/5Yrz5MLtABdfceU0cQ8u/EL6sbBPZclyhef4zdHrVzhCH
	 tDkXPe8Z+mz+iFbsNEIxvDmcaPmLE1ZuEe1W6oSlRnNQg9mBBlaEhTZvMOUOjgL1P5
	 sgHrpLkUmTtWUDk1MiEnX0Mzny+rqte/DJbDov3GJgJ7YTfplSKqpwxNfRX4MqYD+m
	 XWSWpQlJ39NbMLsSEo7EcCAZu5yOjcg7i1kNR23d3Zw4gRBkn8bEErgFII4YBh24Dw
	 9qDpH//v7Czqg==
From: Zorro Lang <zlang@kernel.org>
To: linux-nfs@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Subject: [PATCH] NFSv4: free the stateid on NFS4ERR_STALE during state release
Date: Sat, 19 Dec 2026 23:19:24 +0800
Message-ID: <20261219151924.1378900-1-zlang@kernel.org>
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

When the server revokes a client's state (e.g., via exportfs -u) and
the filehandle goes stale on re-export, a subsequent CLOSE,
DELEGRETURN, or LOCKU compound aborts at PUTFH with NFS4ERR_STALE.
None of their done handlers handles -ESTALE, so the client drops the
stateid locally without ever sending FREE_STATEID.

As a result, the server keeps the revoked stateid and continues to
set SEQ4_STATUS_ADMIN_STATE_REVOKED on every SEQUENCE reply (RFC 8881
section 18.46.3).  This traps the client in a state recovery loop
where concurrent opens stall for minutes in nfs4_wait_clnt_recover(),
and DESTROY_CLIENTID later fails with NFS4ERR_CLIENTID_BUSY on
unmount.

Handle -ESTALE like the other revoked-state errors in
nfs4_close_done(), nfs4_delegreturn_done(), and nfs4_locku_done() by
calling nfs4_free_revoked_stateid() to issue an asynchronous,
best-effort FREE_STATEID.  This is also safe if the state was not
revoked: per RFC 8881 section 18.38.3, FREE_STATEID returns
NFS4ERR_LOCKS_HELD on a live state without modifying it (or
NFS4ERR_BAD_STATEID if already dropped), both of which are ignored.

Verified on the CLOSE path with fstests generic/672 (modern nfs test
mode): runtime drops from ~40 minutes to ~3 minutes, FREE_STATEID is
sent immediately after ESTALE close, SEQ4_STATUS_ADMIN_STATE_REVOKED
clears, and DESTROY_CLIENTID succeeds at unmount.  DELEGRETURN and
LOCKU have the same gap by code inspection and are fixed the same
way.

Link: https://lore.kernel.org/linux-nfs/ayaYVlwRROTT4Hac@zlang-mailbox/
Signed-off-by: Zorro Lang <zlang@kernel.org>
---

Thanks to Chuck Lever for suggesting that the client might have
forgotten the revoked stateid and pointing me to check for
CLOSE/DELEGRETURN failing with NFS4ERR_STALE !

Testing on v7.4-rc7 (fstests generic/672 over modern nfs test mode):
- Before: 2/2 runs hit D-state stall waves (2334s / 2477s), 0
  FREE_STATEID, ~330k SEQUENCE replies with 0x20, 10x CLIENTID_BUSY
  on unmount.
- After:  completed in ~3 min with no stall waves, FREE_STATEID sent
  sub-ms after the ESTALE close, 0x20 cleared after 5 replies,
  DESTROY_CLIENTID succeeded.

Thanks,
Zorro

 fs/nfs/nfs4proc.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
index 6759fa61b9b4..27a15b858d98 100644
--- a/fs/nfs/nfs4proc.c
+++ b/fs/nfs/nfs4proc.c
@@ -3630,6 +3630,7 @@ static void nfs4_close_done(struct rpc_task *task, void *data)
 			goto out_release;
 		case -NFS4ERR_ADMIN_REVOKED:
 		case -NFS4ERR_STALE_STATEID:
+		case -ESTALE:
 		case -NFS4ERR_EXPIRED:
 			nfs4_free_revoked_stateid(server,
 					&calldata->arg.stateid,
@@ -6786,6 +6787,7 @@ static void nfs4_delegreturn_done(struct rpc_task *task, void *calldata)
 		break;
 	case -NFS4ERR_ADMIN_REVOKED:
 	case -NFS4ERR_DELEG_REVOKED:
+	case -ESTALE:
 	case -NFS4ERR_EXPIRED:
 		nfs4_free_revoked_stateid(data->res.server,
 				data->args.stateid,
@@ -7156,6 +7158,7 @@ static void nfs4_locku_done(struct rpc_task *task, void *data)
 				break;
 			fallthrough;
 		case -NFS4ERR_ADMIN_REVOKED:
+		case -ESTALE:
 		case -NFS4ERR_EXPIRED:
 			nfs4_free_revoked_stateid(calldata->server,
 					&calldata->arg.stateid,
-- 
2.56.1


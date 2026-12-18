Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598710;
	b=hiPsCEC6WFXdS/S+GMz0cAvpFfAPtg2yxmoFsSEGvrp4Wu8XEnI3F9Q1S2GrSjvv0nyJ
	 /ASfbSMRgVVINlfOm1QHibuX9upA6H+V/Smoy0bK26+MmxpCg/jPpUz2TxXt/BCTWxM0k
	 UZcc7kmmxNEj56Igex34USM2Yd/rafr9JCqmh+iJTyzH6uP/ZdHBacC5G3bbB7NWy9jSP
	 oi1+iqANDENdJte4ks1KKoT/Bhz/Z9NXOYSaJYVk9FFZzZvebaeYd60H9ZqO8865Nx57u
	 9/yqlTOsisRIyHtfiENLJlp5sDv0JqGRp4BgxfUlu8IrkmgnNUqcZmeXCD3/+M9MJHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598710;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=uy6YbeBFnNfiKeWNb3NE24K/zl/6+E8AiGiWx2Ejye4=;
	b=4X268GFymoOrWk1t1SOh+XkHZ6I4r1UnQLyXazWnFBMj9CeZtT1AZDv58DFLi5kgzD6H
	 U43oQLscjJMo/Wc1kpfp1c09WQfJrYNTGXFcEAgrf/iTBcPjsRPrn4Z0j8czdcZoZousy
	 0TV8aZ8ZWIpTWE2U3ny0V8TKrAyYlR+HJBfw9mPTxPHzyuRHkk7MeAoLm9fv0QU+OtImc
	 CGxkRe64zQqKzsL58jIWt9CiXSroWpRdGS1M1EbmASrvCuE7HNITNAT6aNo8GPBp/yGFL
	 uznT49vLwBbaagfAS/crog3TrXzxBlxIT6rAJ+d8dmzRLkLAn74R/0gw/YxjPQwv73Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRSM8Wb8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F8E606A33D;
	Fri, 18 Dec 2026 12:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRSM8Wb8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 797A51F000D9;
	Fri, 18 Dec 2026 12:58:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598709;
	bh=uy6YbeBFnNfiKeWNb3NE24K/zl/6+E8AiGiWx2Ejye4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=PRSM8Wb8Rg4UHPiouqY0gOfc4KJ1Oi4ItJqF57BFTKLbWVEs7/2LO+bd/A+azNzXP
	 mCzZZUOXjHTfgQT96VwNVJ//rcHSMp6QnOKNqWAtJDY6Qr+gWdOgBTIum4jkMWkMDt
	 DEYDFZY6X+o/GOfav79hdxf3WgULaF5bSqswBI0r8QFNVAvpSyO3dfHx88sDjn/SEE
	 QRlxyCPHEO8WL48NnSN4sz7uYDbEM6bER7PBBCBPPwUT+uTKw7MJiApzfj6zAu7a6f
	 nI7YYaKg1nXTF/X2iDLj6gZBfUDxaYRKx/8XJfudy1bF9zkVe4WOSRrUfcjwFPl5og
	 apGjU5yYkhfLA==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:58:09 -0500
Subject: [PATCH v4 04/13] nfsd: let a delegation's revoker hold freeze
 protection for finalizing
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
Message-Id: <20261218-delegts-wt-v4-4-850eb03f1667@kernel.org>
References: <20261218-delegts-wt-v4-0-850eb03f1667@kernel.org>
In-Reply-To: <20261218-delegts-wt-v4-0-850eb03f1667@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=6033; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=GIPTz5f1SA7xwlTCoLU80nSy4j/8E6JLUdQ6LVe8DNk=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJS3u0QBS55GtmVNRvfj2qYWa6NKwK7KO+FrYK
 CcAYm7BAUqJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUt7gAKCRAADmhBGVaC
 FZkUEADJ7pQOB1/6ybAQRlg2d1lhQFTvXC827QMbDBwpTxOdAPBvoLes2UoKWyg6G5ckeY2WfdS
 HIZqTPYvt3iarvdZ7EjVNFHUQOOoYkqut8NQvL9umMY4Mh9NmHYGj29h91REaGYqHJEPo554MXU
 4cfhZduTC8bhrC5tbcqreZgpGyl9H5sOMG70eaRe0Za+euy9Lndty2N6fJmjDTGp1PiI4DKEBLP
 8WRuk7mx5F4AeHeoUUdmljOcBjbcsp6X0fO7uiEFtV5yfH/NmiThyWoxdF9aCqQjptaoV/wuxPL
 SLKINORhGHpugKjQSiAm0IQ83jO61bMyu6su5R8YzmTycExHqhVSovGM0ZdxVeWgm+zHZUuaZdq
 gCh+F9BKgHziTfZBzrKLgiDKDSWlpeSTE3xxojwSfd6ZNGIszaA0D4yyTt/5OHc0GNx1+RjMB9T
 RTWdtz4J/dsHbScdsStaJ2Y0ZI+AL8SBc8ZpNAKZgiiSoKWp4NztMNVrWMzAN+xsVltnlfiZ1xW
 Nc2LkzexuJjje2GZ+yxcTZrlwqa5LVJSGqB52mGGiQpSRjR6y1vXaLFqHqH8Q12i0ODJ01SCw2H
 6KR6WnpHMocurStBZlXAGJIbH17c14HSQtq8phUZ+saTtAXFjOPLFqagDMZCeJEnPF9ceeg+muy
 Ra/wpG1XUUmUFTg==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

nfsd4_finalize_deleg_timestamps() either waits for freeze protection,
for DELEGRETURN, or tries for it and leaves the times alone while the
filesystem is frozen. Revoking state to unlock a filesystem is going to
hold freeze protection itself, and taking it again would fail once a
freeze is pending, or wait for a freeze that waits for the revoker.

Replace the may_wait bool with an enum that also lets the caller say it
already holds freeze protection, and pass it down through
revoke_delegation(). No change in behavior: every caller still waits or
tries as before.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfsd/nfs4state.c | 59 +++++++++++++++++++++++++++++++++++++----------------
 1 file changed, 41 insertions(+), 18 deletions(-)

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 45c105a1fd2b..10514dbdcbff 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -1477,8 +1477,15 @@ static void __nfsd_update_cmtime_attr(struct file *f, unsigned int flags)
 		nfsd_cmtime_notice(inode, ret);
 }
 
+/* How nfsd4_finalize_deleg_timestamps() gets freeze protection */
+enum nfsd4_freeze {
+	NFSD4_FREEZE_TRY,	/* leave the times alone while frozen */
+	NFSD4_FREEZE_WAIT,	/* wait for a thaw */
+	NFSD4_FREEZE_HELD,	/* the caller holds it */
+};
+
 static void nfsd4_finalize_deleg_timestamps(struct nfs4_delegation *dp, struct file *f,
-					    bool may_wait)
+					    enum nfsd4_freeze freeze)
 {
 	/* don't do anything if FMODE_NOCMTIME isn't set */
 	if ((READ_ONCE(f->f_mode) & FMODE_NOCMTIME) == 0)
@@ -1500,42 +1507,54 @@ static void nfsd4_finalize_deleg_timestamps(struct nfs4_delegation *dp, struct f
 	 * FMODE_NOCMTIME is clear now, so nothing later sets the times.
 	 * DELEGRETURN waits for a thaw as the WRITEs did. The laundromat
 	 * and NFSD shutdown may not, so they leave the times alone while
-	 * the filesystem is frozen.
+	 * the filesystem is frozen. A caller that already holds freeze
+	 * protection says so: taking it again could fail, or wait for a
+	 * freeze that waits for the caller.
 	 */
-	if (may_wait) {
+	switch (freeze) {
+	case NFSD4_FREEZE_WAIT:
 		file_start_write(f);
-	} else if (!file_start_write_trylock(f)) {
-		nfsd_cmtime_notice(file_inode(f), -EBUSY);
-		return;
+		break;
+	case NFSD4_FREEZE_TRY:
+		if (!file_start_write_trylock(f)) {
+			nfsd_cmtime_notice(file_inode(f), -EBUSY);
+			return;
+		}
+		break;
+	case NFSD4_FREEZE_HELD:
+		break;
 	}
 	/* Stamp everything to "now" */
 	__nfsd_update_cmtime_attr(f, ATTR_ATIME);
-	file_end_write(f);
+	if (freeze != NFSD4_FREEZE_HELD)
+		file_end_write(f);
 }
 
-static void nfs4_unlock_deleg_lease(struct nfs4_delegation *dp, bool may_wait)
+static void nfs4_unlock_deleg_lease(struct nfs4_delegation *dp,
+				    enum nfsd4_freeze freeze)
 {
 	struct nfs4_file *fp = dp->dl_stid.sc_file;
 	struct nfsd_file *nf = rcu_dereference_protected(fp->fi_deleg_file, 1);
 
 	WARN_ON_ONCE(!fp->fi_delegees);
 
-	nfsd4_finalize_deleg_timestamps(dp, nf->nf_file, may_wait);
+	nfsd4_finalize_deleg_timestamps(dp, nf->nf_file, freeze);
 	kernel_setlease(nf->nf_file, F_UNLCK, NULL, (void **)&dp);
 	nfsd_fsnotify_recalc_mask(nf);
 	put_deleg_file(fp);
 }
 
-static void __destroy_unhashed_deleg(struct nfs4_delegation *dp, bool may_wait)
+static void __destroy_unhashed_deleg(struct nfs4_delegation *dp,
+				     enum nfsd4_freeze freeze)
 {
 	put_clnt_odstate(dp->dl_clnt_odstate);
-	nfs4_unlock_deleg_lease(dp, may_wait);
+	nfs4_unlock_deleg_lease(dp, freeze);
 	nfs4_put_stid(&dp->dl_stid);
 }
 
 static void destroy_unhashed_deleg(struct nfs4_delegation *dp)
 {
-	__destroy_unhashed_deleg(dp, false);
+	__destroy_unhashed_deleg(dp, NFSD4_FREEZE_TRY);
 }
 
 /**
@@ -1646,12 +1665,15 @@ static void destroy_delegation(struct nfs4_delegation *dp, bool may_wait)
 	unhashed = unhash_delegation_locked(dp, SC_STATUS_CLOSED);
 	spin_unlock(&nn->deleg_lock);
 	if (unhashed)
-		__destroy_unhashed_deleg(dp, may_wait);
+		__destroy_unhashed_deleg(dp, may_wait ? NFSD4_FREEZE_WAIT :
+							NFSD4_FREEZE_TRY);
 }
 
 /**
  * revoke_delegation - dispose of a delegation the server has revoked
  * @dp: delegation to dispose of
+ * @freeze: NFSD4_FREEZE_HELD if the caller holds freeze protection on
+ *	    @dp's filesystem, else NFSD4_FREEZE_TRY
  *
  * The caller holds a reference on @dp, which this function consumes.
  * On NFSv4.1 and newer, @dp's sc_status must already carry
@@ -1667,7 +1689,8 @@ static void destroy_delegation(struct nfs4_delegation *dp, bool may_wait)
  * Context: Takes and releases the client's cl_lock; may sleep after
  *          dropping it.
  */
-static void revoke_delegation(struct nfs4_delegation *dp)
+static void revoke_delegation(struct nfs4_delegation *dp,
+			      enum nfsd4_freeze freeze)
 {
 	struct nfs4_client *clp = dp->dl_stid.sc_client;
 
@@ -1693,14 +1716,14 @@ static void revoke_delegation(struct nfs4_delegation *dp)
 		dp->dl_stid.sc_status |= SC_STATUS_CLOSED;
 		spin_unlock(&clp->cl_lock);
 		nfs4_put_stid(&dp->dl_stid);
-		destroy_unhashed_deleg(dp);
+		__destroy_unhashed_deleg(dp, freeze);
 		return;
 	}
 	list_add(&dp->dl_recall_lru, &clp->cl_revoked);
 	dp->dl_stid.sc_status |= SC_STATUS_FREEABLE;
 out:
 	spin_unlock(&clp->cl_lock);
-	destroy_unhashed_deleg(dp);
+	__destroy_unhashed_deleg(dp, freeze);
 }
 
 /*
@@ -2139,7 +2162,7 @@ static void revoke_one_stid(struct nfsd_net *nn, struct nfs4_client *clp,
 			dp = NULL;
 		spin_unlock(&nn->deleg_lock);
 		if (dp) {
-			revoke_delegation(dp);
+			revoke_delegation(dp, NFSD4_FREEZE_TRY);
 			drop_stid_export(clp, stid);
 		} else
 			nfs4_put_stid(stid);
@@ -8129,7 +8152,7 @@ nfs4_laundromat(struct nfsd_net *nn)
 					dl_recall_lru);
 		clp = dp->dl_stid.sc_client;
 		list_del_init(&dp->dl_recall_lru);
-		revoke_delegation(dp);
+		revoke_delegation(dp, NFSD4_FREEZE_TRY);
 		put_client_no_renew(clp);
 	}
 

-- 
2.56.1


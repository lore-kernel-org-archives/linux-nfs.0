Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611849;
	b=WfOFEFQH8Ug+5g4iTjJnlKvwZaEvGYe38lb0Ae/tNbr8CkXfsMWPZaWsBljEi0rWMNcU
	 Vlnz5tFLjRevb5yYZ35Iv06y8ig+P8umDyo7vGMxJqEWsXzSJUYvi+ft9pnCplDSm9aYV
	 kMgrvHKnto5BC3aCh5icc7Ehle40k+ChXdoO64b2BcbsBSPhDvv6Ac9oml5wR2nM0bB+0
	 qP8ZF24g/BEzcn5dTxZPwAxB2H+ppr2KKSElSmH/NHCyVstoDIDrZzt3JvGPDD2sIAHVU
	 kdwHOGUV0GnQlNkz30+LN8o0RDFViKzfNgpVsrnfZLQtENt0VCoKWiutGqShOd7LnRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611849;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FYEDLFRBUWm/sHAOv7dr+sa2EudscDLFuKlUfvtoJ9Q=;
	b=qujmt1He3NX2egdNTWYl8kuzPEKAduqJerDbCPavSRkL3gw6TnW7DgIQAH4+ZP/GZes3
	 3S/KsfMJlJWnusf4LmYBEgjcR+TYDoGrmVKFuWK+uePthUUn1nsMURl06tX0SxeT/7xXc
	 yh8w7y0AaFNLGEUOiD+i7kK8XZeckqXAXfubkfkEKAeAAZAFACnyjB57N1SODvCeU14kb
	 YMTUKrCwUrilETDwLhfre5MKTscYxMJWJGkZ0n8soeWLDNbXyKYOupxPeOI6oVxLLQjW+
	 SDXwlhjfsfhfloXyvrSnO+tRw5mCPu3KtuoCuMUseEgTrh/UsyHnttKlGNtGf6ZPPPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QCHzalFq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 949CF606A32D
	for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 16:37:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QCHzalFq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6AD01F000DD;
	Fri, 18 Dec 2026 16:37:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797611849;
	bh=FYEDLFRBUWm/sHAOv7dr+sa2EudscDLFuKlUfvtoJ9Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QCHzalFqiZt9d3YSge+WXSnqt0YYB/yUD8b7AdIEmpT4kbRmG2lGRluAa/dVUR9DZ
	 QTU9aveK85xNU74RSOjh4L1RM+MffoAyuWdqfmEiblYMco85gDCjtW5dP+d7idF7YU
	 zN3hE8qYH99AWfmw9v21CAz3iWEYpkd2r0kT06MdgOoH+cZ6nugEvztfjui5yOGUyj
	 fHUi3ulBETYEZaqp1/r1Uxwdj4zEPZOHgDsGsVAz4/lL5svb1n2v4HE/uIqUZ1b0vc
	 4x0PHD9Wua/QMKtCwOi6VKsqEePnbOFkaz4uP66j5d0NDiU2H52GzFUke3WTcljvyy
	 4R9sR042VB59g==
From: Chuck Lever <cel@kernel.org>
To: NeilBrown <neil@brown.name>,
	Jeff Layton <jlayton@kernel.org>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <dai.ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>
Cc: <linux-nfs@vger.kernel.org>
Subject: [PATCH 2/2] NFSD: Release the export when parking a revoked delegation
Date: Fri, 18 Dec 2026 11:37:27 -0500
Message-ID: <20261218163727.487111-2-cel@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218163727.487111-1-cel@kernel.org>
References: <20261218163727.487111-1-cel@kernel.org>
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

When a client does not return a recalled delegation in time, the
laundromat revokes the delegation and parks it on cl_revoked. The
parked stateid keeps its sc_export reference, which pins the exported
vfsmount. Unmounting the exported file system then fails with EBUSY,
even after the path has been unexported.

An NFSv4.1 client releases the parked stateid with FREE_STATEID.
NFSv4.0 does not have that operation, so the stateid stays until NFSD
destroys the client. NFSD_CMD_UNLOCK_EXPORT does not help, because
find_one_export_stid() skips a stateid whose sc_status is not zero.

Only administrative revocation releases the export, in
revoke_one_stid(). Release it in revoke_delegation() instead, where
both paths park the delegation. Release the export there even when
FREE_STATEID has already freed the delegation, since a callback in
flight can still hold a reference to the stateid.

CB_NOTIFY encoding can now lose the export to the laundromat as well as
to an administrator. Without the export's flags,
setup_notify_fhandle() builds a filehandle that is not signed or not
connectable, and NFSD later rejects that filehandle. Omit the
filehandle attribute when the export is gone.

Fixes: ba0cde5dc81d ("NFSD: Track svc_export in nfs4_stid")
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfs4state.c | 11 ++++++++---
 fs/nfsd/nfs4xdr.c   |  7 ++++++-
 2 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index cfd189858fdd..bb4da1245f9d 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -1693,6 +1693,7 @@ static void destroy_delegation(struct nfs4_delegation *dp, bool may_wait)
 static void revoke_delegation(struct nfs4_delegation *dp)
 {
 	struct nfs4_client *clp = dp->dl_stid.sc_client;
+	struct svc_export *exp;
 
 	WARN_ON(!list_empty(&dp->dl_recall_lru));
 	WARN_ON_ONCE(dp->dl_stid.sc_client->cl_minorversion > 0 &&
@@ -1722,8 +1723,13 @@ static void revoke_delegation(struct nfs4_delegation *dp)
 	list_add(&dp->dl_recall_lru, &clp->cl_revoked);
 	dp->dl_stid.sc_status |= SC_STATUS_FREEABLE;
 out:
+	/* Remaining references to @dp would pin the export's vfsmount. */
+	exp = dp->dl_stid.sc_export;
+	dp->dl_stid.sc_export = NULL;
 	spin_unlock(&clp->cl_lock);
 	destroy_unhashed_deleg(dp);
+	if (exp)
+		exp_put(exp);
 }
 
 /*
@@ -2160,10 +2166,9 @@ static void revoke_one_stid(struct nfsd_net *nn, struct nfs4_client *clp,
 		if (!unhash_delegation_locked(dp, SC_STATUS_ADMIN_REVOKED))
 			dp = NULL;
 		spin_unlock(&nn->deleg_lock);
-		if (dp) {
+		if (dp)
 			revoke_delegation(dp);
-			drop_stid_export(clp, stid);
-		} else
+		else
 			nfs4_put_stid(stid);
 		break;
 	case SC_TYPE_LAYOUT:
diff --git a/fs/nfsd/nfs4xdr.c b/fs/nfsd/nfs4xdr.c
index 3ea6e47c2c60..86fee595f4dc 100644
--- a/fs/nfsd/nfs4xdr.c
+++ b/fs/nfsd/nfs4xdr.c
@@ -4327,8 +4327,13 @@ setup_notify_fhandle(struct dentry *dentry, struct nfs4_delegation *dp,
 	struct fid *fid;
 	bool ret = false;
 
-	/* An admin revoke can drop the delegation's export during encoding. */
+	/*
+	 * Revocation can drop the delegation's export during encoding. The
+	 * export's flags determine the format of the filehandle.
+	 */
 	exp = nfs4_stid_get_export(&dp->dl_stid);
+	if (!exp)
+		return false;
 
 	fsid_len = key_len(fi->fi_fhandle.fh_fsid_type);
 	fhp->fh_size = 4 + fsid_len;
-- 
2.56.1


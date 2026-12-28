Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798476104;
	b=3cwnMs5keGzNA3Mi00+CyIv8E3EvMaVYMGidJ7GfNLjHzUsT1tq7JOf7bKmjVpZ7m/tS
	 Q5VuHy95FMGKcbDGn8b54sS8bsdiMQFrcy6mrAZ+4vyXLUfG/ykTMdzzJ8Dedb+qk32f4
	 a0xrR7nASp9gW44jLvKvaPP7GARV423VcX7Zfz7im2O6EAgZWmiFs0m5LXTsah0e7n4yo
	 YJ5iSLHQTbCTHA6vrCGTwKJhm+iYbi5FYdv96uuU11lK0MY6vxZHlgrFP3Odwqigc/2me
	 Papsbw39aaQUCh3WGSqEZmtFhCqhnCDErEGb8an/ZhbFRkRm+cFlvZUvCWn5XD2Bq1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476104;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mugb6aio3agyGRvgwzYh6GhImNvb6slvTMcRoAerUgA=;
	b=C7XcJr6jGZERahfWmMmNxViF3luyUy+me+XIzX5NvVRCrXIXUAd2MyVZSSORrVctW9gS
	 +r5q9I4nVz7LiM6CtU26ScsRk7Clp/GCwU9TpzdWyO/z1VKpRSY1cFedct0qK+9iZhmCK
	 rEV1AE84jWRcfdrVX/Cbtd7SnyzAK0f5b+5e9L2fyvvDo1OwKOGMyjX7ACMO+FTuqMzfu
	 Mvm0NwG6YMBMUScDIQ8mgQ2r94GwxvtxjKbj7F7taqNbvmM0lNOfQn4k6M2PIy5aDw9hw
	 FvzyYQp+9x7hoEyYRunEymPzXWa4jgnLu86Ze2jmBlgX1jC+KsMlUxDAakxZe5RuoIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IBUkHedV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C928606A31F
	for <linux-nfs@vger.kernel.org>; Mon, 28 Dec 2026 16:41:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IBUkHedV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D83F1F000DA;
	Mon, 28 Dec 2026 16:41:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798476103;
	bh=mugb6aio3agyGRvgwzYh6GhImNvb6slvTMcRoAerUgA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=IBUkHedVNwpfd4qJ/Q39OVcHdJ2OfZJuxi84cvLEeJw8NYet3u3MCN3mq4l0m6PFO
	 MZ7wzS+e2+Yo6noTX87jdCqudJFSD8yfGhAL4pvUfr1lEvBSzNvNfEfDCwTnum4Wmi
	 LB2pt6ZMiPPyHkQxZnjbDA2E2fZDxmPiNoM0uuBCUY8mcijQarefPf9O+6w7EitqmB
	 bhAJU8MVrEZ6d/h2vKioWvvPySV9jtomHPkaM5WXlGQ9bI9tRzBsFpnuqiA93SHZFI
	 QH5JuQsg0UAq0Y6G1d0O8G4Xw2VRC1Ai9uqdVP7wPsBW7VnWi+pWTkOAjjnCEjR1my
	 y32ll1SrbZlWw==
From: Chuck Lever <cel@kernel.org>
Date: Mon, 28 Dec 2026 11:41:28 -0500
Subject: [PATCH 3/3] NFSD: Remove unreachable fh_spo_allowed handling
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
Message-Id: <20261228-nfsd-spo-must-allow-gap-v1-3-8a703e677eb1@kernel.org>
References: <20261228-nfsd-spo-must-allow-gap-v1-0-8a703e677eb1@kernel.org>
In-Reply-To: <20261228-nfsd-spo-must-allow-gap-v1-0-8a703e677eb1@kernel.org>
To: Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Andrew Elble <aweits@rit.edu>
Cc: linux-nfs@vger.kernel.org, Chuck Lever <cel@kernel.org>
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=3562; i=cel@kernel.org;
 h=from:subject:message-id; bh=lvallW6cECeKvB3FV42O18luzNmpArKm8fRfkO+qOvY=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrMpFE9A5Y3GAv3bGu2S3g8Hx6RdYrBYM+KXZPY
 J5AWyfVYaKJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazKRRAAKCRAzarMzb2Z/
 l4T7D/4u0nl6aQUkRtjNCGQcr0gf2OGFYIbOcw3QTrPiCzKkyMersxYhPHfDHhqAsQR7zjicUni
 hnl3IDVvfSoQBhJYeen15g2yG8IcbImnjbKphjU/krrSk2Q9ip2WAlZh74L4R1+SkO79u8Rvkvb
 XBZQLjCrGYdfKMBi4lzlHaHhjDOXAKPS6lpy17RZhWBp0u7PwrFfyBoZYj+aNusq2nIIVMDf87/
 Gg/qGcZuJJWpyElp7JN+funvaPagoVyemYBMd0uzzeAsiZZAt01trSowGovZt0ZVYiGcHMz1ZTy
 2L1SrL4sYRm1TWuYNDe3cuC9lG/EtFeKsTh2vxjjZmFTpESovFG3ZbLmKUuPne2sj3f3VF2++LH
 /tMAmaT28+g/Ep/STPT3nWFRRgaKzcxCKWncc46jSaqVhPb1oJHOr91qVygsRc2tjePGIvJ45n7
 rjv97VQpj7KyUZ233N9ctIyoLoIqfH1kpA/uyQxudH2ELDIEN8xhaX5Q2+yAuw04btRnM+lf+ld
 h0ZfPH4JBuO6FXF+J2FnyeCZYiYm+Gamew46qBTjmGp2zSETbqMlIaAXaYkOdFEGNWa+oqJwHi6
 I+iZfYY0vf0a0n6kAYuYOBWh5ESsGo0jg2GjezGh49M3z7YfJoxmjpCBdTpOYzkUP9LOcfVqs7T
 k8YeAChfU01zuAQ==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

Commit 37aa4fe1a592 ("NFSD: Move the spo_must_allow check out of
check_security_flavor()") let an exempt subseries contain any
operation, so it carried fh_spo_allowed along with the filehandle.
fh_compose() copies the flag to a filehandle in the same export,
nfsd4_verify_copy() tests the flag in the saved filehandle, and
nfsd4_proc_compound() clears the flag in the saved filehandle when a
put filehandle operation starts a new subseries.

nfsd4_spo_must_allow() now rejects a subseries that contains an
operation other than a spo_must_allow operation, SAVEFH, LAYOUTRETURN,
GETATTR, or SETATTR, and nfsd4_savefh() clears the flag in the saved
filehandle. The NFSv4 operations that reach fh_compose() with the
current filehandle as its reference are OPEN, LOOKUP, LOOKUPP, CREATE,
and SECINFO_NO_NAME. nfsd4_proc_compound() clears the flag before it
dispatches LOOKUP, LOOKUPP, SECINFO_NO_NAME, or an OPEN by component
name, and nfsd4_spo_must_allow() rejects a subseries that contains
CREATE or any other OPEN.

Remove the copy from fh_compose(), the test from nfsd4_verify_copy(),
and the clearing in nfsd4_proc_compound() of the saved filehandle's
flag.

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfs4proc.c | 8 +-------
 fs/nfsd/nfsfh.c    | 6 ------
 2 files changed, 1 insertion(+), 13 deletions(-)

diff --git a/fs/nfsd/nfs4proc.c b/fs/nfsd/nfs4proc.c
index 424fb6020c00..d10f0c859312 100644
--- a/fs/nfsd/nfs4proc.c
+++ b/fs/nfsd/nfs4proc.c
@@ -1623,9 +1623,7 @@ nfsd4_verify_copy(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 		return nfserr_nofilehandle;
 
 	/* A cached open stateid does not authorize the saved source export. */
-	status = check_nfsd_access(cstate->save_fh.fh_export, rqstp,
-				   cstate->save_fh.fh_spo_allowed ?
-				   NFSD_MAY_BYPASS_FLAVOR : 0);
+	status = check_nfsd_access(cstate->save_fh.fh_export, rqstp, 0);
 	if (status)
 		return status == nfserr_wrongsec ? nfserr_acces : status;
 	crossed = cstate->save_fh.fh_export != cstate->current_fh.fh_export;
@@ -3689,10 +3687,6 @@ nfsd4_proc_compound(struct svc_rqst *rqstp)
 		if (op_handles_wrongsec(op))
 			current_fh->fh_spo_allowed = false;
 
-		/* A new subseries ends the saved filehandle's exemption. */
-		if (op->opdesc->op_flags & OP_IS_PUTFH_LIKE)
-			cstate->save_fh.fh_spo_allowed = false;
-
 		if (op->opdesc->op_get_currentstateid)
 			op->opdesc->op_get_currentstateid(cstate, &op->u);
 		op->status = op->opdesc->op_func(rqstp, cstate, &op->u);
diff --git a/fs/nfsd/nfsfh.c b/fs/nfsd/nfsfh.c
index 9faecec08d6f..725c225fe45e 100644
--- a/fs/nfsd/nfsfh.c
+++ b/fs/nfsd/nfsfh.c
@@ -709,7 +709,6 @@ fh_compose(struct svc_fh *fhp, struct svc_export *exp, struct dentry *dentry,
 
 	struct inode * inode = d_inode(dentry);
 	dev_t ex_dev = exp_sb(exp)->s_dev;
-	bool spo_allowed;
 
 	dprintk("nfsd: fh_compose(exp %02x:%02x/%llu %pd2, ino=%llu)\n",
 		MAJOR(ex_dev), MINOR(ex_dev),
@@ -726,13 +725,8 @@ fh_compose(struct svc_fh *fhp, struct svc_export *exp, struct dentry *dentry,
 	/* If we have a ref_fh, then copy the fh_no_wcc setting from it. */
 	fhp->fh_no_wcc = ref_fh ? ref_fh->fh_no_wcc : false;
 
-	/* The sec= check is per export, so its result holds for @fhp too. */
-	spo_allowed = ref_fh && ref_fh->fh_export == exp &&
-		      ref_fh->fh_spo_allowed;
-
 	if (ref_fh == fhp)
 		fh_put(ref_fh);
-	fhp->fh_spo_allowed = spo_allowed;
 
 	if (fhp->fh_dentry) {
 		printk(KERN_ERR "fh_compose: fh %pd2 not initialized!\n",

-- 
2.56.1


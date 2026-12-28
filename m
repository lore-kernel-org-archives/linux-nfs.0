Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798476103;
	b=HfHkRYWBhLeoFLcSC707/dFUQtmymIfkoZzg5uZ3KPYGulQVSNysH3rMB5xJmVkfsmZY
	 zQmy1sgNkDl2Z7RUlC1KmSWEXXousQaY30xU7P02BTk1+5g8dZwZCaY6y3qrulTCQAj14
	 HN5nk8fZhEKrrO4P+t2/ECm2CyFV9xPCIWknts0arvEXvD5jxsPuIQw5shAO2DUZswQ4k
	 679Y7wNAyoQnLakkTLroQlbHLM+B5bLAESkDx50erqFETahQo/EbYiefVhY3ZgtmYI0Lp
	 ksmkLngn66DGv9P35lu0DUT2XnbNv/rEHQ2T+o825LKLSoNURS9hFSyVhu3n3mm+TQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476103;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0qDTAsbPby5GMW8np6ZtRUAWrje3+Bs31htkN0oEuaQ=;
	b=W/LI47teLLstlgUbHh8ftqzdEWJ8x9ye7C6sHWFKjZOAxwwnFhz6OISdpK757orAetbf
	 gLliefSWJobjFCkbNCYYxTXFbDqyBg47aej3qq7kIYHLeJg3UTzaqoe4yWUmpB8j2iSzP
	 Rjd1lMeUtVvu7PuUIn3aHQy8PoJJYe4FSUuErGna2fxeVolPcVDQho/PgiJw3/VcNaH52
	 DuYFAHa5za6Ky/vT8za4liMSugxWmSu4MGgGgMlv2PH0U2wOzl+zciJDKCtkJYk3vxUxM
	 hblHpdmq+1TNIBFIJqz+1hJR7CpT/BgLqNVmz9Orw0oFfNwI9mfAs0Ab+iouUHnnamg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=evYGRxF3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7607B606A31F
	for <linux-nfs@vger.kernel.org>; Mon, 28 Dec 2026 16:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=evYGRxF3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69F1C1F000D9;
	Mon, 28 Dec 2026 16:41:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798476103;
	bh=0qDTAsbPby5GMW8np6ZtRUAWrje3+Bs31htkN0oEuaQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=evYGRxF3+4CmmW1LH/lpQmkfzTx3O7ryswtK6ssMBDIzmbeR8N6QiTjag52uNklPz
	 DYQCxMfNiXunA5IRKmj8f0xplDUvcJ1GFWF93WDvU10O6gK+Ny5+GtsGFUUdxBE+1W
	 u8rf1RDAEOgKMPfG/murShBgV/nWSe1Q8b6rUNn7f2eicDad8rzKHgtXLyHfQCWFJ/
	 3ArczlNN6WfIHG2EWWpu1gv9T5ITZYr4KwdsP76C5GME+P9lx0kER2yg9gaELgk0qD
	 XKSah+AwjqRNaAzwh/3KeR6y/IyOJD+dNHHesUG45ZGvyBK4GabVDBfLUAH+MZymWC
	 Y9XHw1JkUUIng==
From: Chuck Lever <cel@kernel.org>
Date: Mon, 28 Dec 2026 11:41:27 -0500
Subject: [PATCH 2/3] NFSD: Exempt a subseries from sec= only when every
 operation qualifies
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
Message-Id: <20261228-nfsd-spo-must-allow-gap-v1-2-8a703e677eb1@kernel.org>
References: <20261228-nfsd-spo-must-allow-gap-v1-0-8a703e677eb1@kernel.org>
In-Reply-To: <20261228-nfsd-spo-must-allow-gap-v1-0-8a703e677eb1@kernel.org>
To: Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Andrew Elble <aweits@rit.edu>
Cc: linux-nfs@vger.kernel.org, Dominik Maier <dmnk@google.com>, 
 Chuck Lever <cel@kernel.org>
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=6626; i=cel@kernel.org;
 h=from:subject:message-id; bh=p+sytR4CWxH7Zf/3p2ZaKUlVO7WMTRdAhGYHfNlzmZ8=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrMpFDPtWqfTzcZfnYzH5IpUSWMn058L7NZ4IiX
 hZzyyNC9WaJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazKRQwAKCRAzarMzb2Z/
 l+LbD/4waGN0M+lfWBeLUvhfm/5JwmdjRBqqIPaT79HaxQvlt0EvoW+lcuLaz3zyZ76L5edCTYU
 1HNBOVPaPIjSwX6nYV3LLRi/SzTG2KeKc8jcqgoNBK3FvXz2OhheJbixPPxmwgDVK5p8BghJY+5
 L3RmIHZDI+M/Q3K2atrfIKCmEbnN/GvZkOHYyDSE8/0fTlSMUMXE5Sflqk/bpxDpVUG+zDdNOaW
 /x3ruoYGfGJ9kUVOnmPVyWlCeMPFj7gRejF/tU5C1cnpW/qmIw6S8qj4w8Jumf/bHmOxdgwXlKO
 H9PNQHOS57lsXCw9xtBuDvN26bNMj801CaOmZL+SR7NEYe3IVRdbUMDG37REhv8qDQW4O1qRuwf
 CZ2nyxoZgNHwtNijweWZwtzzzuaI8GlMbIILjkh4TEYhRiyc/H34kTVK9C2SM/vHYFY1FLwJvfI
 uNJvz6nOXlzWCUrb22RtAO8SuCZVgTSJkIHaj0lVw7tmKuBS1UjaLK8rAEyoX/Pzm5lJ9Hi9Gbj
 fezi4TMikD+HtaWRHBEAaejxNUTyff5d2NzISsksAVh7z4ujikRfEs7Ys8FziMvYiVjs6yXDN+M
 mPbEqTUslti4Yy34enMlKlpSUY+4LdxTwN2GkFdDLyJIjbsYTdY827h9vGXMb47kn32jfHwqfaP
 K5C/Azaa06ZCLqQ==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

An NFSv4.1 client whose client ID uses SP4_MACH_CRED can read and
modify a file on an export whose sec= list excludes the machine
credential's flavor. nfsd4_check_putfh_access() sets fh_spo_allowed
when nfsd4_spo_must_allow() finds one spo_must_allow operation after
PUTFH, and __fh_verify() then skips the flavor check for every
operation that uses the current filehandle. With a krb5i machine
credential and a sec=krb5p export, NFSD executes the WRITE in PUTFH,
WRITE, CLOSE. RFC 8881 Section 18.35.3 grants the machine credential
only to the operations in spo_must_allow.

Have nfsd4_spo_must_allow() return false when an operation that uses
the current filehandle is neither in spo_must_allow nor accepted by
the new nfsd4_spo_companion_op(). PUTFH then returns NFS4ERR_WRONGSEC,
as RFC 8881 Section 2.6.3.1.1.7 requires on a security tuple mismatch.

nfsd4_spo_companion_op() accepts the operations the Linux NFS client
places between PUTFH and CLOSE, OPEN_DOWNGRADE, or DELEGRETURN. NFSD
does not return those operations in spo_must_allow, so rejecting them
would keep the machine credential from closing a file or returning a
delegation. After the change, NFSD still executes a GETATTR that
precedes a CLOSE whose stateid is not valid, so the machine credential
can read any file's attributes on such an export, apart from ACLs and
the security label.

An operation that nfsd4_decode_compound() decoded has an in-range
opnum and a non-NULL opdesc, so end the scan at a decode failure and
remove the tests for both.

Fixes: ed94164398c9 ("nfsd: implement machine credential support for some operations")
Reported-by: Dominik Maier <dmnk@google.com>
Closes: https://lore.kernel.org/linux-nfs/20261119192322.2691590-1-dmnk@google.com/
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfs4proc.c | 77 +++++++++++++++++++++++++++++++++++++++++-------------
 1 file changed, 59 insertions(+), 18 deletions(-)

diff --git a/fs/nfsd/nfs4proc.c b/fs/nfsd/nfs4proc.c
index 2c339098fa75..424fb6020c00 100644
--- a/fs/nfsd/nfs4proc.c
+++ b/fs/nfsd/nfs4proc.c
@@ -895,6 +895,8 @@ nfsd4_savefh(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 	     union nfsd4_op_u *u)
 {
 	fh_dup2(&cstate->save_fh, &cstate->current_fh);
+	/* The SP4_MACH_CRED exemption covers only the current filehandle. */
+	cstate->save_fh.fh_spo_allowed = false;
 	if (HAS_CSTATE_FLAG(cstate, CURRENT_STATE_ID_FLAG)) {
 		memcpy(&cstate->save_stateid, &cstate->current_stateid, sizeof(stateid_t));
 		SET_CSTATE_FLAG(cstate, SAVED_STATE_ID_FLAG);
@@ -4557,18 +4559,49 @@ static const struct nfsd4_operation nfsd4_ops[] = {
 	},
 };
 
+/*
+ * The Linux NFS client sends these operations between PUTFH and a CLOSE,
+ * OPEN_DOWNGRADE, or DELEGRETURN that carries the machine credential.
+ */
+static bool nfsd4_spo_companion_op(const struct nfsd4_op *op)
+{
+	switch (op->opnum) {
+	case OP_LAYOUTRETURN:
+		return true;
+	case OP_GETATTR:
+		/*
+		 * NFS clients differ in the attributes requested ahead of a
+		 * CLOSE, so list the attributes refused, not those permitted.
+		 */
+		return !(op->u.getattr.ga_bmval[0] & FATTR4_WORD0_ACL) &&
+		       !(op->u.getattr.ga_bmval[2] &
+			 (FATTR4_WORD2_SECURITY_LABEL |
+			  FATTR4_WORD2_POSIX_DEFAULT_ACL |
+			  FATTR4_WORD2_POSIX_ACCESS_ACL));
+	case OP_SETATTR:
+		/* Delegated timestamps, sent ahead of DELEGRETURN */
+		return !op->u.setattr.sa_bmval[0] &&
+		       !op->u.setattr.sa_bmval[1] &&
+		       (op->u.setattr.sa_bmval[2] & NFSD4_DELEG_TIME_BITS) &&
+		       !(op->u.setattr.sa_bmval[2] & ~NFSD4_DELEG_TIME_BITS);
+	default:
+		return false;
+	}
+}
+
 /**
- * nfsd4_spo_must_allow - Determine if the current subseries contains an
- * operation that is allowed to be sent with machine credentials
+ * nfsd4_spo_must_allow - Determine if the current subseries is allowed to
+ * be sent with machine credentials
  *
  * @rqstp: an NFSv4 COMPOUND request that nfsd4_proc_compound() is processing
  *
- * Checks whether the operations after the current one, up to the next operation
- * that replaces the current filehandle, include a spo_must_allow op that uses
- * the current filehandle.
+ * Checks the operations after the current one, up to the next operation
+ * that replaces the current filehandle. At least one of the operations that
+ * use the current filehandle has to be a spo_must_allow op, and each of the
+ * others has to be SAVEFH or one that nfsd4_spo_companion_op() accepts.
  *
- * Return: %true if such an operation is present and @rqstp carries the client's
- * machine credential, otherwise %false.
+ * Return: %true if the subseries passes that check and @rqstp carries the
+ * client's machine credential, otherwise %false.
  */
 
 static bool nfsd4_spo_must_allow(struct svc_rqst *rqstp)
@@ -4578,6 +4611,7 @@ static bool nfsd4_spo_must_allow(struct svc_rqst *rqstp)
 	struct nfsd4_op *this;
 	struct nfsd4_compound_state *cstate = &resp->cstate;
 	struct nfs4_op_map *allow;
+	bool found = false;
 	u32 opiter;
 
 	if (cstate->minorversion == 0)
@@ -4587,22 +4621,29 @@ static bool nfsd4_spo_must_allow(struct svc_rqst *rqstp)
 	opiter = resp->opcnt;
 	while (opiter < argp->opcnt) {
 		this = &argp->ops[opiter++];
+		/* An operation that failed to decode is not executed. */
+		if (this->status)
+			break;
 		/* Later operations use the filehandle this one sets. */
-		if (this->opdesc &&
-		    ((this->opdesc->op_flags & OP_IS_PUTFH_LIKE) ||
-		     op_handles_wrongsec(this)))
+		if ((this->opdesc->op_flags & OP_IS_PUTFH_LIKE) ||
+		    op_handles_wrongsec(this))
 			break;
 		/* Only an operation that uses the filehandle can exempt it. */
-		if (this->opdesc &&
-		    (this->opdesc->op_flags & ALLOWED_WITHOUT_FH))
+		if (this->opdesc->op_flags & ALLOWED_WITHOUT_FH)
 			continue;
-		if (this->opnum <= LAST_NFS4_OP &&
-		    test_bit(this->opnum, allow->u.longs) &&
-		    cstate->clp->cl_mach_cred &&
-		    nfsd4_mach_creds_match(cstate->clp, rqstp))
-			return true;
+		/* need_wrongsec_check() does not count SAVEFH either. */
+		if (this->opnum == OP_SAVEFH)
+			continue;
+		if (test_bit(this->opnum, allow->u.longs)) {
+			found = true;
+			continue;
+		}
+		/* The exemption would cover this operation too. */
+		if (!nfsd4_spo_companion_op(this))
+			return false;
 	}
-	return false;
+	return found && cstate->clp->cl_mach_cred &&
+	       nfsd4_mach_creds_match(cstate->clp, rqstp);
 }
 
 int nfsd4_max_reply(struct svc_rqst *rqstp, struct nfsd4_op *op)

-- 
2.56.1


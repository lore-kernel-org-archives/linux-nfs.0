Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611849;
	b=fsF2FlJi290dBXpV07IvRunRA5tidDonI9s29LPVzA6X74LqfsI1UBFGxn+ylefeRX/u
	 xzlZ9nvLC+nZ2NFWgs1OuIILYNObWbSH2/qCPYjaeHP6sxtDpEaKLLNiUBcMS6QdCHgJY
	 x32bGWC1y12EZ3O6HwDep+hn2mUhU4okcAfpHuvLKcUkmyZ0qYcTGJk5rQOGz9qTfkk6x
	 w2moltz5HTiIkjO6gTBqAdknQ/gXuS8Fik5xX7hd6bRosfqQhMSf/rapr5LQmv7gZX+Jf
	 ZI2alUHWuYCrlAHLpKSpLSVOtMNwT+nVxZBgJyct9BOF7DBGqMee0vfEQeyALRqnRjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611849;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+D3OJQrGmGZlZnqiBYjwlV7pVRPn+XWZyWCwglfEdXw=;
	b=YxxVCC3IixuPtVTwRJnn+sWsM/zOY4eQ4YwMwe00z9hAgPNvRYgZcXw4CiM2lfkkmoXQ
	 Y++HgmShOyh27hrB/i/fFDduG07X+ZHq+ntm6+pqdGusPw3MeCrsu/y868OJFSV51RV8G
	 17agCnuDFnEVVapoRYYM/ybkWkRZhNyrnOk5mbwD4RV1EXbQccxMRasnhA+BhDfzKBcJw
	 417UtGuj/j5GF/wA78wrJnfy382cNh7mKohMSfLkZ5dFs2PsuKxAkceslziUQrsZN2zir
	 uA2UogmuErf5wxFOUWEY26hQWkR1UY2qPELQ3SQKdjGOnyC2h/zEhwxpsdbq1SupbLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c80Zy8yX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0978A606A32E
	for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 16:37:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c80Zy8yX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A6861F000DB;
	Fri, 18 Dec 2026 16:37:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797611848;
	bh=+D3OJQrGmGZlZnqiBYjwlV7pVRPn+XWZyWCwglfEdXw=;
	h=From:To:Cc:Subject:Date;
	b=c80Zy8yXPVJ9fjjHursivPxphprMltBvBptqIdOSwcXEhCiy6dPPd2sH+cnFlxIw1
	 2sgQxtoL9wO6ictchRANJi75OxMlRL+uA12jczkzn6xb12ONTPKOyA3btyZxt4h/1c
	 8Fw4mfIeKfGSC44y1CGKBnHEL4jKDbAKhfEmnT9k9T5Hna2oTY7XD3kGhiwkkaHlmb
	 CujF3HJvYtB0FmbzQT5U0J3yRD7ea/WVX9luWgWKxBjnazr7W9s3jIUPmqWCzKN0/B
	 NwJWxf/ztLIPzYEnTDTOIBKrYi5kfiR9BI4id+mre7iE9097rlEDYn6shYtatdX6vm
	 YMMWdzXruoX4A==
From: Chuck Lever <cel@kernel.org>
To: NeilBrown <neil@brown.name>,
	Jeff Layton <jlayton@kernel.org>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <dai.ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>
Cc: <linux-nfs@vger.kernel.org>
Subject: [PATCH 1/2] NFSD: Do not grant a layout or delegation from a revoked stateid
Date: Fri, 18 Dec 2026 11:37:26 -0500
Message-ID: <20261218163727.487111-1-cel@kernel.org>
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

An administrator can revoke an open or delegation stateid after a
LAYOUTGET or OPEN has looked it up, but before NFSD copies sc_export to
the new layout or delegation stateid. Revocation clears the parent's
sc_export, so the new stateid is created without an export.

find_one_export_stid() skips a stateid whose sc_export is NULL.
NFSD_CMD_UNLOCK_EXPORT therefore never revokes the new stateid, whose
open file pins the exported vfsmount. Unmounting the file system fails
with EBUSY until the client returns the layout or delegation, or NFSD
expires the client.

Fail the layout allocation or the delegation grant when the parent
stateid no longer has an export. LAYOUTGET then returns NFS4ERR_DELAY,
and the retry finds the parent stateid revoked. OPEN succeeds without
a delegation.

Fixes: 2eac189bb059 ("NFSD: Add NFSD_CMD_UNLOCK_EXPORT netlink command")
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfs4layouts.c | 5 +++++
 fs/nfsd/nfs4state.c   | 5 ++++-
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/fs/nfsd/nfs4layouts.c b/fs/nfsd/nfs4layouts.c
index f57370448565..d6d437f08bd6 100644
--- a/fs/nfsd/nfs4layouts.c
+++ b/fs/nfsd/nfs4layouts.c
@@ -373,6 +373,11 @@ nfsd4_alloc_layout_stateid(struct nfsd4_compound_state *cstate,
 	nfsd4_init_cb(&ls->ls_recall, clp, &nfsd4_cb_layout_ops,
 			NFSPROC4_CLNT_CB_LAYOUT);
 
+	if (!stp->sc_export) {
+		nfs4_put_stid(stp);
+		return NULL;
+	}
+
 	if (parent->sc_type == SC_TYPE_DELEG) {
 		rcu_read_lock();
 		ls->ls_file = nfsd_file_get(rcu_dereference(fp->fi_deleg_file));
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index e8b9a5fc7ed6..cfd189858fdd 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -1426,7 +1426,8 @@ nfs4_put_stid(struct nfs4_stid *s)
  * Context: Takes and releases the client's cl_lock. Does not sleep.
  *
  * Return: the svc_export, which the caller releases with exp_put(), or
- * NULL if @stid does not have one
+ * NULL if revoking or closing @stid has already released it. A stateid
+ * created without an export is invisible to NFSD_CMD_UNLOCK_EXPORT.
  */
 struct svc_export *nfs4_stid_get_export(struct nfs4_stid *stid)
 {
@@ -7255,6 +7256,8 @@ nfs4_set_delegation(struct nfsd4_open *open,
 	nfs4_delegation_record_grant_slot(dp, cstate);
 
 	dp->dl_stid.sc_export = nfs4_stid_get_export(&stp->st_stid);
+	if (!dp->dl_stid.sc_export)
+		goto out_clnt_odstate;
 
 	fl = nfs4_alloc_init_lease(dp, 0);
 	if (!fl)
-- 
2.56.1


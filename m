Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561969;
	b=1NGfn8hR5gwfs+JDJv7RfkfoL6YpQ2ofbc8OAQyPZoviVGBoq7qKZ6O8T3tXXCKpWn8W
	 Jedvsu9bm1HxWN4CdcU0nka5eiI8+r9/QaWt/RwbU4B1hTMdrEozGjxSH2YUV6Q9xNCMB
	 SUEZeLqG+NuT6riSRSsvTr5rUdq0WFaVjizUHyGbnSHf9O4JRlbGUtIUGS1oEWOR4WXGb
	 UYEMsL04XOSSjZEdLVqNap4kv7glEQufRojgrSHm9Pm+dkACBLuaweGUV+KWpxR42bVnA
	 oSSRT1ztrNFILZcvEicYmVB0uGZnr3UJ46pSNGio2rACYmUndnw3D064JbYmgppHROw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=63D2zgXjvsj9EU8ClzUnyMB2s5o5WjktyiDjZS+KfoI=;
	b=Z/3G3omsK442XdaDRAhjDwA8CVahcfftCpEE+YQP1mFp9l6v5NrjIhKsszDA2VbeNYl9
	 r/FP9WX8rjMfrsdGrvLL+pasnM1Z9dpSWMQgoCYQbY3e2e7/SPGahWpaJKONi62wmVR/Q
	 FN2/5ml3ivN8/+DMTipEXufCWZ4YQ4hUBM4DA5fahVkeBN0WFwjupqZI8PG60ASdEvZm3
	 n1FypXToZd//sx03ID6gbpnNFWINhN8XLRzjX+RQJjC6xMU11H9CMt7gyJKjs/5vBEv1w
	 ycPHqESykqbtAFCf3aTEkyevTwoIrKzVpcjGhQHabf41keuZx0nsJ19ypn6wXt+XLqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mFJDx+jw;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE90B606A68D
	for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 16:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE90B606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mFJDx+jw
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bbf590f4fdso2286162a91.1
        for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 08:32:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798561967; x=1799166767; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=63D2zgXjvsj9EU8ClzUnyMB2s5o5WjktyiDjZS+KfoI=;
        b=mFJDx+jwmQOpMiWzSDlm7NRKkf6TnMRcRa1OtIl6PJJGXFyevraTGgESaf5qT22myR
         8Eu9QTz0QIZ9RDTWA1loajDANcQDoU1/TdHucea8QhjefclmMDVJ/0OJ4kga+1J1kX7e
         kPMVCMRUAzHW1KRv5xGv3AIeJMrl1p0HSDGvCmmJnfNPTnx35PCG1vp1Tugbdihe+lmE
         OWq7ss3xx9yWYhhEbroTjyHl+JSwA472kej/7yuV9IbHPPnE3qUmTMvPZ5/d/18WzceV
         whKsZ9kqn6HklUuSYBKhMru8E/XWQOojgMvha2aHGeix/SNWFFjm9vfT+jQoKw0j7thU
         JlQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561967; x=1799166767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=63D2zgXjvsj9EU8ClzUnyMB2s5o5WjktyiDjZS+KfoI=;
        b=uKieoTTIxnlmpfEiCADODVg7WbrN09FPl5fVnSU7oG4y12uVloN5H8aop/c3xzD8Hk
         TYpb2tVr7yfiMqT/PGKonew8qBJN/wOCgROPn5GuIcgWP85RT0FHA0zqN5gMkWXT6Rsg
         3Pc0QmW58L5tM82QLWCs/jq7aHzahRqjuQTSJ+HKnFMZLbse+XeVRp9oaWSwt1TDIbub
         Ctxc+SgcZ11/7BoPfDMWc6Jno+PjXywQPs/it+E6f2qHEExd0e3W9qHq2TjoENpr7vIm
         v2fjxX8piS0zRXdbVq5LqNudgZGvrVJ6uOk8aUgzo9Qry0eJuBQNgfA5nFmPuaFdxIXj
         HOKA==
X-Gm-Message-State: AB4q+uFZpb1jGQVMc29BpqGRO8DPGWl0bqf247b55a0OzmFu2YNMpwt+
	vCCH9ltpFHDr6oRrGYOLM8FBq7MAhFL0bopEh941Cl+hF6d6Po8wO9KVyZ+VkUn+
X-Gm-Gg: AZFdTZdS8Y1kLBzDfkXJYy3hOxhR4qX8VUFxPlMgdPEQx+ByGLqMLoMFME0fDSXrQdP
	qL1q0hQSaaw2bpfa9jjDnXML3JrsmQP2EhS44kAua2IDAW/XHFJl5J7T2SUy3VeL/9dcrNXki/I
	Y5Tkr/jm92ENU9kLLeK2L6H4oKqsyn5qt6KbcJAjVVk91bMZWpDgApPpuDnoRJN77AzSElYVljd
	6CxZvghkG05ebAefXT2te4BYhAUqpAQSsGTOhJrqEE5yN4PU+AwpCIzbHnDsFsI8q93QqpcaN9V
	TF6+za6jH3t1779cbEAciJ0YA9M2AhF7N3iL9+luksA3R1CcfaHIge4Uf7f+IfKwxoL6oUN0g80
	f/ktRWGiZ/U7kyxXxij13M//L8Y1gVHcRe1WSGcdDVCA0NcTSPzikRIaBbuCs+0Qyz2i6UokAlT
	5qUtNGgS5KsIPjV70a0NAbMgDS439Q1TD3yFj+tL39GZOaDtoupBqgdcRVAD4dD/qZqFvbo9qoL
	DuUW3uE+/BehJASgopwXv0E8coYwf3Vlqzsp+GaisaFWanD2cOLeEvbqV/Gdtcp8Ro20uXx1RHs
	wu+x+nLALIWdB5QXWm4ZbNifqyNEBaQtmFRyI5qKwmfgS2xTnoFSG6m9RrV3t8FcgeJspIt2ns4
	k0EmWuUckFoRgHvta99w3aQu+bzcc0mX+2r0xemxTE6R3mk+dnkdfZbAwD5Khsg3MU7kumHs8OS
	XmC8g40PEyyOrTjmT7//Bp
X-Received: by 2002:a17:90b:3844:b0:3bc:ce5b:1f17 with SMTP id 98e67ed59e1d1-3bcce5b21c6mr985215a91.29.1798561966852;
        Tue, 29 Dec 2026 08:32:46 -0800 (PST)
Received: from fedora (n49-177-87-40.rdl1.qld.optusnet.com.au. [49.177.87.40])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm5184322a91.7.2026.12.29.08.32.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:32:46 -0800 (PST)
From: Ronnie Sahlberg <ronniesahlberg@gmail.com>
To: linux-nfs@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	selinux@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 03/14] nfsd: Act as the LSM subject a client asserts with RPCSEC_GSSv3
Date: Wed, 30 Dec 2026 02:32:11 +1000
Message-ID: <20261229163222.2650404-4-ronniesahlberg@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
References: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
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

When a request asserts a label with RPCSEC_GSSv3, make that label the
subjective security of nfsd's override credentials, so that the LSM
checks every access as the client process. For SELinux, nfsd needs the
kernel_service use_as_override permission on the asserted domain.

- Compare the LSM subject in nfsd_match_cred(), so that the file cache
  keeps files opened as different subjects apart.

- Drop the override credentials when a request is done, and before
  looking up a filehandle on a no_subtree_check export, so that nothing
  runs as an earlier request's or operation's subject.

- Refuse asserted labels with EACCES unless SELinux is in use. Smack
  does not restrict kernel threads and AppArmor cannot change their
  subject, so nothing would be enforced. Refuse nfsd's own subject too,
  as it is typically unconfined.

- Recall all delegations when the LSM policy changes, as clients open
  delegated files without asking the server. Don't grant a delegation to
  a compound that began before the change.

- Run asynchronous COPY with the request's credentials rather than
  kthreadd's.

The files of an nfs4_file (fi_fds[]) are still shared between subjects;
a later patch deals with them.

Signed-off-by: Ronnie Sahlberg <ronniesahlberg@gmail.com>
---
 fs/nfsd/auth.c      |  92 +++++++++++++++++++++++-
 fs/nfsd/auth.h      |   3 +
 fs/nfsd/filecache.c |   8 +++
 fs/nfsd/lockd.c     |   3 +
 fs/nfsd/netns.h     |   4 ++
 fs/nfsd/nfs4proc.c  |  25 ++++---
 fs/nfsd/nfs4state.c | 167 ++++++++++++++++++++++++++++++++++++++++----
 fs/nfsd/nfsctl.c    |   2 +
 fs/nfsd/nfsfh.c     |   6 +-
 fs/nfsd/nfssvc.c    |  32 ++++++---
 fs/nfsd/state.h     |   1 +
 fs/nfsd/xdr4.h      |   2 +
 12 files changed, 310 insertions(+), 35 deletions(-)

diff --git a/fs/nfsd/auth.c b/fs/nfsd/auth.c
index 5ef9a0466eda..74f876a32774 100644
--- a/fs/nfsd/auth.c
+++ b/fs/nfsd/auth.c
@@ -2,10 +2,14 @@
 /* Copyright (C) 1995, 1996 Olaf Kirch <okir@monad.swb.de> */
 
 #include <linux/sched.h>
+#include <linux/security.h>
 #include "nfsd.h"
 #include "export.h"
 #include "auth.h"
 
+/* Smack exempts kernel threads, and AppArmor cannot change their subject */
+static bool nfsd_lsm_enforces __ro_after_init;
+
 int nfsexp_flags(struct svc_cred *cred, struct svc_export *exp)
 {
 	struct exp_flavor_info *f;
@@ -19,6 +23,81 @@ int nfsexp_flags(struct svc_cred *cred, struct svc_export *exp)
 
 }
 
+/**
+ * nfsd_reset_creds - drop the identity a request acted as
+ *
+ * nfsd_setuser() installs a request's identity as the thread's override
+ * credentials. Drop it once the request is done, so that what the
+ * thread does next without going through nfsd_setuser() does not act as
+ * that identity, and in particular not as the LSM subject its client
+ * asserted.
+ */
+void nfsd_reset_creds(void)
+{
+	put_cred(revert_creds(get_cred(current_real_cred())));
+}
+
+/**
+ * nfsd_lsm_init - find out whether the LSM can enforce asserted labels
+ *
+ * It has to check what a kernel thread does as the subject the thread
+ * acts as, which only SELinux does.
+ */
+void __init nfsd_lsm_init(void)
+{
+	struct lsm_context ctx = { };
+	struct lsm_prop prop = { };
+
+	security_cred_getlsmprop(current_cred(), &prop);
+	if (security_lsmprop_to_secctx(&prop, &ctx, LSM_ID_SELINUX) < 0)
+		return;
+	security_release_secctx(&ctx);
+	nfsd_lsm_enforces = true;
+}
+
+/* Set once nfsd has acted as an LSM subject other than its own */
+static bool nfsd_labels_used;
+
+/**
+ * nfsd_labels_in_use - has nfsd acted as a subject other than its own
+ *
+ * Return: true once a request has acted as an LSM subject other than
+ * nfsd's own.
+ */
+bool nfsd_labels_in_use(void)
+{
+	return READ_ONCE(nfsd_labels_used);
+}
+
+/*
+ * Make @new act as the LSM subject @secid. Refuse the request if the LSM
+ * would not check it as that subject, although its client was told the
+ * label was accepted, and if it asserts nfsd's own subject, which is
+ * typically unconfined.
+ */
+static int nfsd_act_as(struct cred *new, u32 secid)
+{
+	struct lsm_prop before = { }, after = { };
+	int err;
+
+	if (!nfsd_lsm_enforces) {
+		pr_warn_once("nfsd: labels are only enforced with SELinux: refusing requests that assert one\n");
+		return -EACCES;
+	}
+	security_cred_getlsmprop(new, &before);
+	err = set_security_override(new, secid);
+	if (err)
+		return err;
+	security_cred_getlsmprop(new, &after);
+	if (!memcmp(&before, &after, sizeof(before))) {
+		pr_warn_once("nfsd: refusing requests that assert nfsd's own LSM subject\n");
+		return -EACCES;
+	}
+	if (!READ_ONCE(nfsd_labels_used))
+		WRITE_ONCE(nfsd_labels_used, true);
+	return 0;
+}
+
 int nfsd_setuser(struct svc_cred *cred, struct svc_export *exp)
 {
 	struct group_info *rqgi;
@@ -28,7 +107,7 @@ int nfsd_setuser(struct svc_cred *cred, struct svc_export *exp)
 	int flags = nfsexp_flags(cred, exp);
 
 	/* discard any old override before preparing the new set */
-	put_cred(revert_creds(get_cred(current_real_cred())));
+	nfsd_reset_creds();
 	new = prepare_creds();
 	if (!new)
 		return -ENOMEM;
@@ -80,6 +159,17 @@ int nfsd_setuser(struct svc_cred *cred, struct svc_export *exp)
 	else
 		new->cap_effective = cap_raise_nfsd_set(new->cap_effective,
 							new->cap_permitted);
+
+	/* Act as the asserted subject; the LSM decides whether nfsd may */
+	if (cred->cr_label_secid) {
+		int err = nfsd_act_as(new, cred->cr_label_secid);
+
+		if (err) {
+			abort_creds(new);
+			return err;
+		}
+	}
+
 	put_cred(override_creds(new));
 	return 0;
 
diff --git a/fs/nfsd/auth.h b/fs/nfsd/auth.h
index 832bc957980d..4f6291e1e555 100644
--- a/fs/nfsd/auth.h
+++ b/fs/nfsd/auth.h
@@ -17,6 +17,9 @@ struct svc_rqst;
  * client user
  */
 int nfsd_setuser(struct svc_cred *cred, struct svc_export *exp);
+void nfsd_reset_creds(void);
+void nfsd_lsm_init(void);
+bool nfsd_labels_in_use(void);
 
 struct user_namespace *nfsd_user_namespace(const struct svc_rqst *rqstp);
 
diff --git a/fs/nfsd/filecache.c b/fs/nfsd/filecache.c
index 4a73030480d6..3b974fe11697 100644
--- a/fs/nfsd/filecache.c
+++ b/fs/nfsd/filecache.c
@@ -40,6 +40,7 @@
 #include <linux/seq_file.h>
 #include <linux/rhashtable.h>
 #include <linux/nfslocalio.h>
+#include <linux/security.h>
 
 #include "vfs.h"
 #include "nfsd.h"
@@ -98,8 +99,15 @@ static struct rhltable			nfsd_file_rhltable
 static bool
 nfsd_match_cred(const struct cred *c1, const struct cred *c2)
 {
+	struct lsm_prop p1 = { }, p2 = { };
 	int i;
 
+	/* The LSM would see one subject use a file another opened */
+	security_cred_getlsmprop(c1, &p1);
+	security_cred_getlsmprop(c2, &p2);
+	if (memcmp(&p1, &p2, sizeof(p1)))
+		return false;
+
 	if (!uid_eq(c1->fsuid, c2->fsuid))
 		return false;
 	if (!gid_eq(c1->fsgid, c2->fsgid))
diff --git a/fs/nfsd/lockd.c b/fs/nfsd/lockd.c
index 2683939ffd91..b7a1016d2f69 100644
--- a/fs/nfsd/lockd.c
+++ b/fs/nfsd/lockd.c
@@ -11,6 +11,7 @@
 #include <linux/lockd/bind.h>
 #include <linux/nfs_fh.h>
 #include "nfsd.h"
+#include "auth.h"
 #include "nfserr.h"
 #include "vfs.h"
 
@@ -55,6 +56,8 @@ static int nlm_fopen(struct svc_rqst *rqstp, struct nfs_fh *f,
 		access |= NFSD_MAY_BYPASS_GSS;
 	nfserr = nfsd_open(rqstp, &fh, S_IFREG, access, filp);
 	fh_put(&fh);
+	/* lockd's thread must not go on acting as this request's identity */
+	nfsd_reset_creds();
 
 	switch (nfserr) {
 	case nfs_ok:
diff --git a/fs/nfsd/netns.h b/fs/nfsd/netns.h
index 16be473f2c04..73013131c3ed 100644
--- a/fs/nfsd/netns.h
+++ b/fs/nfsd/netns.h
@@ -260,6 +260,10 @@ struct nfsd_net {
 	struct shrinker		*nfsd_deleg_shrinker;
 	struct work_struct	nfsd_courtesy_work;
 	struct work_struct	nfsd_deleg_work;
+	/* recall delegations when the LSM policy changes */
+	struct notifier_block	nfsd_policy_nb;
+	struct work_struct	nfsd_policy_work;
+	atomic_t		nfsd_policy_seq;	/* policy changes seen */
 
 	/* courtesy scan requests the reaper has not retired yet */
 	atomic_long_t		nfsd_shrink_backlog;
diff --git a/fs/nfsd/nfs4proc.c b/fs/nfsd/nfs4proc.c
index d10f0c859312..fec23687ec1a 100644
--- a/fs/nfsd/nfs4proc.c
+++ b/fs/nfsd/nfs4proc.c
@@ -2418,8 +2418,10 @@ static int nfsd4_do_async_copy(void *data)
 	if (nfsd4_ssc_is_inter(copy)) {
 		struct file *filp;
 
-		filp = nfsd42_ssc_open(copy->ss_nsui->nsui_vfsmount,
-				       &copy->c_fh, &copy->stateid);
+		/* The LSM checks the reads against the subject that opened the file */
+		scoped_with_creds(async->cp_cred)
+			filp = nfsd42_ssc_open(copy->ss_nsui->nsui_vfsmount,
+					       &copy->c_fh, &copy->stateid);
 		if (IS_ERR(filp)) {
 			switch (PTR_ERR(filp)) {
 			case -EBADF:
@@ -2431,12 +2433,14 @@ static int nfsd4_do_async_copy(void *data)
 			/* ss_mnt will be unmounted by the laundromat */
 			goto do_callback;
 		}
-		nfserr = nfsd4_do_copy(copy, filp, copy->nf_dst->nf_file,
-				       false);
+		scoped_with_creds(async->cp_cred)
+			nfserr = nfsd4_do_copy(copy, filp,
+					       copy->nf_dst->nf_file, false);
 		nfsd4_cleanup_inter_ssc(copy->ss_nsui, filp, copy->nf_dst);
 	} else {
-		nfserr = nfsd4_do_copy(copy, copy->nf_src->nf_file,
-				       copy->nf_dst->nf_file, false);
+		scoped_with_creds(async->cp_cred)
+			nfserr = nfsd4_do_copy(copy, copy->nf_src->nf_file,
+					       copy->nf_dst->nf_file, false);
 	}
 
 do_callback:
@@ -2451,8 +2455,10 @@ static int nfsd4_do_async_copy(void *data)
 	set_bit(NFSD4_COPY_F_COMPLETED, &copy->cp_flags);
 	trace_nfsd_copy_async_done(async->cp_stid.sc_client, copy);
 	atomic_dec(&copy->cp_nn->pending_async_copies);
-	if (copy->cp_res.wr_bytes_written > 0 && copy->attr_update)
-		nfsd_update_cmtime_attr(copy->nf_dst->nf_file, 0);
+	if (copy->cp_res.wr_bytes_written > 0 && copy->attr_update) {
+		scoped_with_creds(async->cp_cred)
+			nfsd_update_cmtime_attr(copy->nf_dst->nf_file, 0);
+	}
 	nfsd4_send_cb_offload(async);
 	/* Drop the kthread's reference (taken in nfsd4_copy()); copy may be freed after this. */
 	nfs4_put_copy(async);
@@ -2540,6 +2546,8 @@ nfsd4_copy(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 		       NFS4_MAX_SESSIONID_LEN);
 		async_copy->cp_cb_offload.co_referring_slotid = cstate->slot->sl_index;
 		async_copy->cp_cb_offload.co_referring_seqno = cstate->slot->sl_seqid;
+		/* The files may be open as the client's LSM subject: copy as it too */
+		async_copy->cp_cred = get_current_cred();
 		task = kthread_create(nfsd4_do_async_copy, async_copy,
 				      "%s", "copy thread");
 		if (IS_ERR(task))
@@ -3583,6 +3591,7 @@ nfsd4_proc_compound(struct svc_rqst *rqstp)
 	resp->tag = args->tag;
 	resp->rqstp = rqstp;
 	cstate->minorversion = args->minorversion;
+	cstate->policy_seq = atomic_read(&nn->nfsd_policy_seq);
 	fh_init(current_fh, NFS4_FHSIZE);
 	fh_init(save_fh, NFS4_FHSIZE);
 	/*
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index b6dc06586227..2c81d0200655 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -60,6 +60,7 @@
 #include "netns.h"
 #include "pnfs.h"
 #include "filecache.h"
+#include "auth.h"
 #include "nfs4xdr_gen.h"
 #include "trace.h"
 
@@ -1051,6 +1052,7 @@ static void nfsd4_free_async_copy_stid(struct nfs4_stid *stid)
 
 	if (copy->copy_task)
 		put_task_struct(copy->copy_task);
+	put_cred(copy->cp_cred);
 	kfree(copy->cp_copy.cp_src);
 	kmem_cache_free(async_copy_slab, copy);
 }
@@ -6547,14 +6549,16 @@ static const struct nfsd4_callback_ops nfsd4_cb_recall_ops = {
 	.opcode		= OP_CB_RECALL,
 };
 
-/* Called from break_lease() with flc_lock held. */
-static bool
-nfsd_break_deleg_cb(struct file_lease *fl)
+/*
+ * Recall @dp. Called with the flc_lock of the inode its lease is on
+ * held, which serializes recalls: a delegation is counted as in recall
+ * once, whether the VFS breaks its lease, a change of LSM policy
+ * recalls it, or both.
+ */
+static void nfsd_recall_deleg(struct nfs4_delegation *dp)
 {
-	struct nfs4_delegation *dp = (struct nfs4_delegation *) fl->c.flc_owner;
 	struct nfs4_file *fp = dp->dl_stid.sc_file;
 	struct nfs4_client *clp = dp->dl_stid.sc_client;
-	struct nfsd_net *nn;
 
 	trace_nfsd_cb_recall(&dp->dl_stid);
 
@@ -6567,11 +6571,24 @@ nfsd_break_deleg_cb(struct file_lease *fl)
 	if (!dp->dl_recalled) {
 		dp->dl_recalled = true;
 		atomic_inc(&clp->cl_delegs_in_recall);
-		if (try_to_expire_client(clp)) {
-			nn = net_generic(clp->net, nfsd_net_id);
-			mod_delayed_work(laundry_wq, &nn->laundromat_work, 0);
-		}
-		fp->fi_had_conflict = true;
+	}
+
+	fp->fi_had_conflict = true;
+	nfsd_break_one_deleg(dp);
+}
+
+/* Called from break_lease() with flc_lock held. */
+static bool
+nfsd_break_deleg_cb(struct file_lease *fl)
+{
+	struct nfs4_delegation *dp = (struct nfs4_delegation *) fl->c.flc_owner;
+	struct nfs4_client *clp = dp->dl_stid.sc_client;
+	struct nfsd_net *nn;
+
+	/* Only for a conflict: a policy change is no reason to drop a client */
+	if (try_to_expire_client(clp)) {
+		nn = net_generic(clp->net, nfsd_net_id);
+		mod_delayed_work(laundry_wq, &nn->laundromat_work, 0);
 	}
 
 	/*
@@ -6581,10 +6598,119 @@ nfsd_break_deleg_cb(struct file_lease *fl)
 	 */
 	fl->fl_break_time = 0;
 
-	nfsd_break_one_deleg(dp);
+	nfsd_recall_deleg(dp);
 	return false;
 }
 
+/*
+ * A delegation lets its client open the file for any of its processes,
+ * and answer from its caches, without asking the server, which only
+ * answers an ACCESS call per LSM subject that the client caches for as
+ * long as it holds the delegation. Once nfsd acts as the LSM subjects
+ * clients assert, a change of LSM policy would therefore not reach
+ * those accesses until the delegations were returned: recall them all
+ * when the LSM reports one.
+ */
+
+/* Find clp's next delegation from *id on, not in recall and older than seq */
+static struct nfs4_delegation *
+nfsd4_next_deleg_to_recall(struct nfs4_client *clp, int seq, unsigned long *id)
+{
+	struct nfs4_delegation *dp = NULL;
+	struct nfs4_stid *stid;
+
+	spin_lock(&clp->cl_lock);
+	while ((stid = idr_get_next_ul(&clp->cl_stateids, id)) != NULL) {
+		(*id)++;
+		if (!(stid->sc_type & SC_TYPE_DELEG) || stid->sc_status)
+			continue;
+		dp = delegstateid(stid);
+		/* Not hashed yet: its lease may not be set */
+		if (dp->dl_recalled || dp->dl_policy_seq - seq >= 0 ||
+		    !delegation_hashed(dp)) {
+			dp = NULL;
+			continue;
+		}
+		refcount_inc(&stid->sc_count);
+		break;
+	}
+	spin_unlock(&clp->cl_lock);
+	return dp;
+}
+
+static void nfsd4_policy_recall_one(struct nfs4_delegation *dp)
+{
+	struct file_lock_context *ctx;
+	struct nfsd_file *nf;
+
+	rcu_read_lock();
+	nf = nfsd_file_get(rcu_dereference(dp->dl_stid.sc_file->fi_deleg_file));
+	rcu_read_unlock();
+	if (!nf)
+		return;
+	ctx = locks_inode_context(file_inode(nf->nf_file));
+	if (ctx) {
+		spin_lock(&ctx->flc_lock);
+		/* Unhashed meanwhile: its client is done with it */
+		if (delegation_hashed(dp))
+			nfsd_recall_deleg(dp);
+		spin_unlock(&ctx->flc_lock);
+	}
+	nfsd_file_put(nf);
+}
+
+static void nfsd4_policy_recall_worker(struct work_struct *work)
+{
+	struct nfsd_net *nn = container_of(work, struct nfsd_net,
+					   nfsd_policy_work);
+	int seq = atomic_read(&nn->nfsd_policy_seq);
+	unsigned int idhashval;
+
+	spin_lock(&nn->client_lock);
+	for (idhashval = 0; idhashval < CLIENT_HASH_SIZE; idhashval++) {
+		struct list_head *head = &nn->conf_id_hashtbl[idhashval];
+		struct nfs4_client *clp;
+retry:
+		list_for_each_entry(clp, head, cl_idhash) {
+			struct nfs4_delegation *dp;
+			unsigned long id = 0;
+			bool expired;
+
+			if (is_client_expired(clp))
+				continue;
+			/* Pin clp as in nfsd4_revoke_states() */
+			atomic_inc(&clp->cl_rpc_users);
+			spin_unlock(&nn->client_lock);
+			while ((dp = nfsd4_next_deleg_to_recall(clp, seq, &id))) {
+				nfsd4_policy_recall_one(dp);
+				nfs4_put_stid(&dp->dl_stid);
+				cond_resched();
+			}
+			spin_lock(&nn->client_lock);
+			expired = is_client_expired(clp);
+			put_client_no_renew_locked(clp);
+			/* force_expire_client() unhashed it: there is no next client */
+			if (expired)
+				goto retry;
+		}
+	}
+	spin_unlock(&nn->client_lock);
+}
+
+static int nfsd4_policy_change(struct notifier_block *nb,
+			       unsigned long event, void *data)
+{
+	struct nfsd_net *nn = container_of(nb, struct nfsd_net,
+					   nfsd_policy_nb);
+
+	if (event != LSM_POLICY_CHANGE)
+		return NOTIFY_DONE;
+	atomic_inc(&nn->nfsd_policy_seq);
+	if (nfsd_labels_in_use())
+		queue_work(laundry_wq, &nn->nfsd_policy_work);
+	return NOTIFY_DONE;
+}
+
 /**
  * nfsd_breaker_owns_lease - Check if lease conflict was resolved
  * @fl: Lock state to check
@@ -7285,6 +7411,7 @@ nfs4_set_delegation(struct nfsd4_open *open,
 	 * CB_RECALL to completion from that point on.
 	 */
 	nfs4_delegation_record_grant_slot(dp, cstate);
+	dp->dl_policy_seq = cstate->policy_seq;
 
 	dp->dl_stid.sc_export = nfs4_stid_get_export(&stp->st_stid);
 	if (!dp->dl_stid.sc_export)
@@ -7350,9 +7477,11 @@ nfs4_set_delegation(struct nfsd4_open *open,
 	 * has queued a recall whose prepare takes deleg_lock. The prepare
 	 * doesn't queue an unhashed delegation for revocation, so the
 	 * laundromat would never revoke a delegation granted after the
-	 * break.
+	 * break. Nor grant one if the LSM policy changed since the access
+	 * was checked.
 	 */
-	if (fp->fi_had_conflict)
+	if (fp->fi_had_conflict ||
+	    dp->dl_policy_seq != atomic_read(&nn->nfsd_policy_seq))
 		status = -EAGAIN;
 	else
 		status = hash_delegation_locked(dp, fp);
@@ -10522,6 +10651,9 @@ nfs4_state_start_net(struct net *net)
 	ret = nfs4_state_create_net(net);
 	if (ret)
 		return ret;
+	INIT_WORK(&nn->nfsd_policy_work, nfsd4_policy_recall_worker);
+	nn->nfsd_policy_nb.notifier_call = nfsd4_policy_change;
+	register_blocking_lsm_notifier(&nn->nfsd_policy_nb);
 	locks_start_grace(net, &nn->nfsd4_manager);
 	nfsd4_client_tracking_init(net);
 	/* safe for laundromat to run now */
@@ -10564,6 +10696,8 @@ nfs4_state_shutdown_net(struct net *net)
 	struct list_head *pos, *next, reaplist;
 	struct nfsd_net *nn = net_generic(net, nfsd_net_id);
 
+	unregister_blocking_lsm_notifier(&nn->nfsd_policy_nb);
+	cancel_work_sync(&nn->nfsd_policy_work);
 	shrinker_free(nn->nfsd_courtesy_shrinker);
 	shrinker_free(nn->nfsd_deleg_shrinker);
 	cancel_work_sync(&nn->nfsd_courtesy_work);
@@ -11119,6 +11253,7 @@ nfsd_get_dir_deleg(struct nfsd4_compound_state *cstate,
 	if (!dp)
 		goto out_delegees;
 	nfs4_delegation_record_grant_slot(dp, cstate);
+	dp->dl_policy_seq = cstate->policy_seq;
 	if (cstate->current_fh.fh_export)
 		dp->dl_stid.sc_export =
 			exp_get(cstate->current_fh.fh_export);
@@ -11152,7 +11287,11 @@ nfsd_get_dir_deleg(struct nfsd4_compound_state *cstate,
 	spin_lock(&nn->deleg_lock);
 	spin_lock(&clp->cl_lock);
 	spin_lock(&fp->fi_lock);
-	status = hash_delegation_locked(dp, fp);
+	/* The LSM policy changed since the access was checked: do not grant */
+	if (dp->dl_policy_seq != atomic_read(&nn->nfsd_policy_seq))
+		status = -EAGAIN;
+	else
+		status = hash_delegation_locked(dp, fp);
 	spin_unlock(&fp->fi_lock);
 	spin_unlock(&clp->cl_lock);
 	spin_unlock(&nn->deleg_lock);
diff --git a/fs/nfsd/nfsctl.c b/fs/nfsd/nfsctl.c
index aacfc5fc6933..7765400ad394 100644
--- a/fs/nfsd/nfsctl.c
+++ b/fs/nfsd/nfsctl.c
@@ -36,6 +36,7 @@
 #include "filecache.h"
 #include "trace.h"
 #include "netlink.h"
+#include "auth.h"
 
 /*
  *	We have a single directory with several nodes in it.
@@ -3147,6 +3148,7 @@ static int __init init_nfsd(void)
 {
 	int retval;
 
+	nfsd_lsm_init();
 	retval = nfsd4_init_slabs();
 	if (retval)
 		return retval;
diff --git a/fs/nfsd/nfsfh.c b/fs/nfsd/nfsfh.c
index 725c225fe45e..5bf25f2f3e9b 100644
--- a/fs/nfsd/nfsfh.c
+++ b/fs/nfsd/nfsfh.c
@@ -298,7 +298,11 @@ static __be32 nfsd_set_fh_dentry(struct svc_rqst *rqstp, struct net *net,
 		 * access control settings being in effect, we cannot
 		 * fix that case easily.
 		 */
-		struct cred *new = prepare_creds();
+		struct cred *new;
+
+		/* Nor as the LSM subject of the request's previous filehandle */
+		nfsd_reset_creds();
+		new = prepare_creds();
 		if (!new) {
 			error =  nfserrno(-ENOMEM);
 			goto out;
diff --git a/fs/nfsd/nfssvc.c b/fs/nfsd/nfssvc.c
index 156e1ac59729..a1020fddc829 100644
--- a/fs/nfsd/nfssvc.c
+++ b/fs/nfsd/nfssvc.c
@@ -28,6 +28,7 @@
 #include <net/net_namespace.h>
 
 #include "nfsd.h"
+#include "auth.h"
 #include "nfserr.h"
 #include "nfs4ctl.h"
 #include "cache.h"
@@ -1078,17 +1079,7 @@ static void nfsd_status_counter_set_idle(struct svc_rqst *rqstp)
 			  (rqstp->rq_status_counter | 1) + 1);
 }
 
-/**
- * nfsd_dispatch - Process an NFS or NFSACL or LOCALIO Request
- * @rqstp: incoming request
- *
- * This RPC dispatcher integrates the NFS server's duplicate reply cache.
- *
- * Return values:
- *  %0: Processing complete; do not send a Reply
- *  %1: Processing complete; send Reply in rqstp->rq_res
- */
-int nfsd_dispatch(struct svc_rqst *rqstp)
+static int __nfsd_dispatch(struct svc_rqst *rqstp)
 {
 	struct nfsd_thread_local_info *ntli = rqstp->rq_private;
 	const struct svc_procedure *proc = rqstp->rq_procinfo;
@@ -1164,6 +1155,25 @@ int nfsd_dispatch(struct svc_rqst *rqstp)
 	return 1;
 }
 
+/**
+ * nfsd_dispatch - Process an NFS or NFSACL or LOCALIO Request
+ * @rqstp: incoming request
+ *
+ * This RPC dispatcher integrates the NFS server's duplicate reply cache.
+ *
+ * Return values:
+ *  %0: Processing complete; do not send a Reply
+ *  %1: Processing complete; send Reply in rqstp->rq_res
+ */
+int nfsd_dispatch(struct svc_rqst *rqstp)
+{
+	int ret = __nfsd_dispatch(rqstp);
+
+	/* The reply is encoded: drop the identity the request acted as */
+	nfsd_reset_creds();
+	return ret;
+}
+
 /**
  * nfssvc_decode_voidarg - Decode void arguments
  * @rqstp: Server RPC transaction context
diff --git a/fs/nfsd/state.h b/fs/nfsd/state.h
index 3e2349738d54..1935bc81be2c 100644
--- a/fs/nfsd/state.h
+++ b/fs/nfsd/state.h
@@ -316,6 +316,7 @@ struct nfs4_delegation {
 	/* For recall: */
 	int			dl_retries;
 	struct nfsd4_callback	dl_recall;
+	int			dl_policy_seq;	/* of the compound it was granted in */
 	bool			dl_recalled;
 	bool			dl_recall_rejected;
 	bool			dl_written;
diff --git a/fs/nfsd/xdr4.h b/fs/nfsd/xdr4.h
index ecd65f7639ee..756ea3fdffb6 100644
--- a/fs/nfsd/xdr4.h
+++ b/fs/nfsd/xdr4.h
@@ -61,6 +61,7 @@ struct nfsd4_compound_state {
 	struct nfsd4_session	*session;
 	struct nfsd4_slot	*slot;
 	int			data_offset;
+	int			policy_seq;	/* nfsd_policy_seq at the start */
 	bool			slot_owned;
 	size_t			iovlen;
 	u32			minorversion;
@@ -665,6 +666,7 @@ struct nfsd4_async_copy {
 
 	struct list_head	copies;		/* nfs4_client.async_copies */
 	struct task_struct	*copy_task;
+	const struct cred	*cp_cred;	/* the COPY request's */
 	refcount_t		refcount;
 	unsigned int		cp_ttl;
 	struct nfsd4_cb_offload	cp_cb_offload;
-- 
2.56.0


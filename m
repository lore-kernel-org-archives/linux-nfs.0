Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561981;
	b=3xXkyDC4Yped017QYlhdCwrjQf6y2+MBZ3gWnQCzvO5ZbgujiocO9ClxsUVTkayFjf+I
	 fDQIDWTmkp2LLxMIU/LwM32AqYyHxgyk2ugI3W3knePTSsu/fJZThRlv8PAu1QJ1p0Pqi
	 XBsjmtWgNw/eQ0/EY5ElM7+rQEJAgDuNYblDiyPSpp12oYE6Kadyc+MxKN4qzsQ9J5/Ao
	 hj2LwE4XGfTemlvktsnDSiHAVhzNjxw5SYI5h6Zf5nx89oaRPyCum+qU1l7rVXMry7Rpq
	 Tl5hKWYqsHf6E+C64cC87E8PPVzuoIRj2M4YyuKzPhRNaJopyMzWXmwOZMnBJ99ccvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P6/x9feDHcNoOecChdNstDJctp7D+5oW7nQNIm0qtOU=;
	b=EWaGZiMm/u4davCnmny40dTqmgzvJguckdB/2ha6nf8Yahxn3kCTSzSWKQ1Qa1F83vaG
	 P2M7hfIXlSeqCX4UWJMSZp7wCzMiu/dF0mrtxoRtptN+p2G7dzfZ8cInLcBmg7ugd0did
	 1jB8DXJh4P42wl34Gszb7Bhxbu1V5nJYzZkHKmm0m5D80ozsk0tbOCDV1/3gQd9/SZ7v2
	 0trpIlmizENR1dZIZI4LYq+E3IFzTftQjr/ZfT94evGVfmCzpUNcYST34oo8mT44e1UTy
	 uZOgQPTCAeitaucVf6uQYdfqlePG8ztdAaxGh5MSgw2570Hct2f+GEd2z7t8fSX8Z+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aDZZGg1f;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E58606A31F
	for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 16:33:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44E58606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aDZZGg1f
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8f22638ba4dso4351479b3a.2
        for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 08:33:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798561981; x=1799166781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P6/x9feDHcNoOecChdNstDJctp7D+5oW7nQNIm0qtOU=;
        b=aDZZGg1fWZGO+zzeS+iGmtog6CJ374VDKmlFatrlIwpwfqF6lz5zazwgLOFXPcITEW
         Dg3r8NipQaME758RgiIYPSvGuGc/hkhL13FgmXLX2fx6560+9Lz/iebZK2xnaVT4mKbe
         GPa/1Yz3zkvYRo2oMnnzIraOP0xKZ540Whql42Wb7e2RPBTSdhNwx746K8cRznuyX5aq
         VAHWIzHFzopEFsQL+IQeZe2jQ+X+RUJ9qTWUqRqjQe0F+RJzm/tP+FZR8dupHdll9Mo8
         Di+hb/OUZBvt3g03UsdTBBolDGA/I79pKj6/nRIvvZYD6FDiCxm+mwLSKKrcfY5FwpMY
         50og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561981; x=1799166781;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P6/x9feDHcNoOecChdNstDJctp7D+5oW7nQNIm0qtOU=;
        b=2vkLlEtj3Ig5u/4lyHYO9iWLvq2qMzc09aXBbqk5N8JOEbFYytGfn8Qcl3lr5JLs5n
         0c7i+HFS7nydR2xjCfX8HBaWR6ltl+cBnUoDN9zbUm4T2qZhUdFZj6lyME/APCJSqc1Y
         G8bcbzAQ/OA8ObiuLFk60u9Zf/MteoNVo9g1Bx+/q8rmTIXdpOqVRI1l1Nm9rnmtPTvT
         oeRxfVUXeja8GDRYELHzzYKoxh+l5X+maDnR4DqE/YxYS4QmILGasEOxBVX/1OHmXgx9
         9mkhdrhhVCIDCWqu78ux88W31egDbcnNSLbbRA7KhoXRCcSWl0MDCUWA/CYELYjg6vVo
         0+jw==
X-Gm-Message-State: AB4q+uG2acIPFtJEYUlakNNvS9uHKyaumKXYi9YsZWigIu4dfdKNlLMJ
	c+9fHBzTaCV0pCPa3KXpc82OHiGMrwFfcrSl9/+AeLQ+NR1swpSmO5L9kKkZDEGx
X-Gm-Gg: AZFdTZdOBd/JV9kGbdgx1a7puydM0n5DfurunYmCZEWBTZriUhcygSZ8T19q/RsKCCQ
	Ou7p72CvTkM6oveKQW+BWYCVj9bZiIXw/UM0H0DwLVxz/HvrwodpTV/B6ghC/S7a4SOWNC4LZs6
	SPlJkT38uFwPOOi78jCkT3wfbP62LSgbrRCh0MGm/iGrx23MWdgSSMHC3CKa29H+u+v/GEpaGL7
	O01CcVwCr7ZKOIlhRB6Tljv5+1cGMvzeZi6j4SZFyv6m+PQoHMvCiZPTiYv4iwqcIfwh594DVhP
	bm/sp5Tdun+LOB5MNfR6fzYfKdaZ9VbvKNGFC1kfQRwHkSW7cH/OuDKH6x91agYI8vCPGXu3Tll
	8amWcYsVkwnwCj9CaSi8wPWAnXcTPIJ9ylXfjIbsy0Dt1ktYQcfbNgWQzlJpMdyv5K0Y9Ln179f
	ED63UAL5HQOeACtglDTwEcnizOOBc+SXEKzh5OmZflIZ7AbmXsNxO7rPZ88VG8zKdZkI4tq/gR1
	GPmmdrXF6+llnPM3jEiRBaUkm7g+Pzqss27ZqkQwERkBnxvDe06JC7dYg0+Yxe1l2O81sNBYjJH
	RuBJulgO2G9TehCschpS80y7xMlECoCX0SUDbHpcz/1jkyLt8gUE6g64yjjAqmeZrlVs/OUivVe
	8XzsmzgZMVna5ZLmxE6VXk73EIHOatXnqnFg8Xu5VViCUU6QoYlmaWRzxFttspmtQGMG05+dgmT
	U=
X-Received: by 2002:a17:90b:1d02:b0:3bb:a373:d9a0 with SMTP id 98e67ed59e1d1-3bbbb48d168mr17532449a91.27.1798561980561;
        Tue, 29 Dec 2026 08:33:00 -0800 (PST)
Received: from fedora (n49-177-87-40.rdl1.qld.optusnet.com.au. [49.177.87.40])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm5184322a91.7.2026.12.29.08.32.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:33:00 -0800 (PST)
From: Ronnie Sahlberg <ronniesahlberg@gmail.com>
To: linux-nfs@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	selinux@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 06/14] nfsd: Enforce labels on all exports with a default_label parameter
Date: Wed, 30 Dec 2026 02:32:14 +1000
Message-ID: <20261229163222.2650404-7-ronniesahlberg@gmail.com>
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

A request without a label acts as nfsd's own LSM subject, which is
unconfined with SELinux. Any client can avoid MAC by leaving the label
out.

Add a default_label module parameter. When set, requests without a label
act as that subject, on every export and for every security flavor and
NFS version.

nfsd fails to load if the label is unknown, if it is nfsd's own subject
or if SELinux is not in use, rather than serve with labels unenforced.
SELinux resolves every label to nfsd's own subject until its policy is
loaded, so an nfsd built into the kernel does not start with a
default_label.

Signed-off-by: Ronnie Sahlberg <ronniesahlberg@gmail.com>
---
 .../admin-guide/kernel-parameters.txt         | 11 ++++
 fs/nfsd/auth.c                                | 62 ++++++++++++++++++-
 fs/nfsd/auth.h                                |  1 +
 fs/nfsd/nfsctl.c                              |  3 +
 4 files changed, 74 insertions(+), 3 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 4f2654f8facc..d8ceb665acdb 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -4417,6 +4417,17 @@ Kernel parameters
 			driver. A non-zero value sets the minimum interval
 			in seconds between layoutstats transmissions.
 
+	nfsd.default_label=
+			[NFS] Enforce labels on all exports: requests whose
+			client asserts no RPCSEC_GSSv3 label act as this
+			LSM subject, rather than as the kernel's own, on
+			every export and for every flavor and NFS version.
+			If the LSM does not recognize it, or it is the
+			kernel's own, nfsd does not load. nfsd has to be a
+			module, loaded after the LSM's policy.
+			Format: <string>, an LSM context, such as
+			system_u:system_r:nfsd_unlabeled_t:s0 for SELinux
+
 	nfsd.inter_copy_offload_enable=
 			[NFSv4.2] When set to 1, the server will support
 			server-to-server copies for which this server is
diff --git a/fs/nfsd/auth.c b/fs/nfsd/auth.c
index 74f876a32774..b61c2de206e5 100644
--- a/fs/nfsd/auth.c
+++ b/fs/nfsd/auth.c
@@ -2,6 +2,8 @@
 /* Copyright (C) 1995, 1996 Olaf Kirch <okir@monad.swb.de> */
 
 #include <linux/sched.h>
+#include <linux/sched/task.h>
+#include <linux/moduleparam.h>
 #include <linux/security.h>
 #include "nfsd.h"
 #include "export.h"
@@ -10,6 +12,58 @@
 /* Smack exempts kernel threads, and AppArmor cannot change their subject */
 static bool nfsd_lsm_enforces __ro_after_init;
 
+/* The LSM subject of requests without a label, on every export and NFS version */
+static char nfsd_default_label[256];
+module_param_string(default_label, nfsd_default_label,
+		    sizeof(nfsd_default_label), 0444);
+MODULE_PARM_DESC(default_label,
+		 "Enforce labels on all exports: the LSM subject (e.g. SELinux context) requests without an RPCSEC_GSSv3 label assertion act as");
+static u32 nfsd_default_secid;
+
+/**
+ * nfsd_label_init - resolve the default_label module parameter
+ *
+ * nfsd does not load with a default_label the LSM does not recognize,
+ * or cannot enforce, rather than serve with labels unenforced, nor with
+ * its own subject, which it would refuse every request for. Before a
+ * policy is loaded, SELinux takes any label for that one.
+ *
+ * Return: 0, or a negative errno.
+ */
+int __init nfsd_label_init(void)
+{
+	const struct cred *own;
+	u32 own_secid;
+	int err;
+
+	if (!nfsd_default_label[0])
+		return 0;
+	if (nfsd_lsm_enforces)
+		err = security_secctx_to_secid(nfsd_default_label,
+					       strlen(nfsd_default_label),
+					       &nfsd_default_secid);
+	else
+		err = -EOPNOTSUPP;
+	if (err) {
+		pr_err("nfsd: default_label \"%s\" is not an LSM subject (%d), so labels cannot be enforced: not loading\n",
+		       nfsd_default_label, err);
+		return err;
+	}
+	own = prepare_kernel_cred(&init_task);
+	if (!own)
+		return -ENOMEM;
+	security_cred_getsecid(own, &own_secid);
+	put_cred(own);
+	if (nfsd_default_secid == own_secid) {
+		pr_err("nfsd: default_label \"%s\" is nfsd's own LSM subject, or no LSM policy is loaded yet: not loading\n",
+		       nfsd_default_label);
+		return -EINVAL;
+	}
+	pr_info("nfsd: labels enforced on all exports: requests without an RPCSEC_GSSv3 label assertion act as %s\n",
+		nfsd_default_label);
+	return 0;
+}
+
 int nfsexp_flags(struct svc_cred *cred, struct svc_export *exp)
 {
 	struct exp_flavor_info *f;
@@ -103,6 +157,7 @@ int nfsd_setuser(struct svc_cred *cred, struct svc_export *exp)
 	struct group_info *rqgi;
 	struct group_info *gi;
 	struct cred *new;
+	u32 secid;
 	int i;
 	int flags = nfsexp_flags(cred, exp);
 
@@ -160,9 +215,10 @@ int nfsd_setuser(struct svc_cred *cred, struct svc_export *exp)
 		new->cap_effective = cap_raise_nfsd_set(new->cap_effective,
 							new->cap_permitted);
 
-	/* Act as the asserted subject; the LSM decides whether nfsd may */
-	if (cred->cr_label_secid) {
-		int err = nfsd_act_as(new, cred->cr_label_secid);
+	/* Act as the asserted or default subject; the LSM decides whether nfsd may */
+	secid = cred->cr_label_secid ?: nfsd_default_secid;
+	if (secid) {
+		int err = nfsd_act_as(new, secid);
 
 		if (err) {
 			abort_creds(new);
diff --git a/fs/nfsd/auth.h b/fs/nfsd/auth.h
index 4f6291e1e555..344f047793c6 100644
--- a/fs/nfsd/auth.h
+++ b/fs/nfsd/auth.h
@@ -20,6 +20,7 @@ int nfsd_setuser(struct svc_cred *cred, struct svc_export *exp);
 void nfsd_reset_creds(void);
 void nfsd_lsm_init(void);
 bool nfsd_labels_in_use(void);
+int nfsd_label_init(void);
 
 struct user_namespace *nfsd_user_namespace(const struct svc_rqst *rqstp);
 
diff --git a/fs/nfsd/nfsctl.c b/fs/nfsd/nfsctl.c
index 7765400ad394..c7bf0cf81185 100644
--- a/fs/nfsd/nfsctl.c
+++ b/fs/nfsd/nfsctl.c
@@ -3149,6 +3149,9 @@ static int __init init_nfsd(void)
 	int retval;
 
 	nfsd_lsm_init();
+	retval = nfsd_label_init();
+	if (retval)
+		return retval;
 	retval = nfsd4_init_slabs();
 	if (retval)
 		return retval;
-- 
2.56.0


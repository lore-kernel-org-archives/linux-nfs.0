Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561959;
	b=mTPZNl9BgO3az9cfI8DsaequkPprJuCqdtV4IixlsN9098xVwRXLHBJw5vexWukzWSWm
	 wY/9U0+wIhsxUkgpCl1zjrhhw/dj6OnGn4jys4M2tMDukLiHILXgM4yWU5eyFm7ocSsPo
	 RaF+8WZcmokRmk9h6ep/9JPQ/QZxWdqIn+HkWGLh+uw86X6StYnURKU9HGC2BLU5fRjwv
	 nMPzaDDFHWO4mcX7TVOCB0NaaoHMZOmq5T4ZNPSRpKY9CK5B/bcLjPjNdAQlzTh3TtRjf
	 caCrMxo/yw4J1B+aXtIydBF0q8aJrGlvXTxFIpOQ20flUr6ZXOXzMGAlMm0AsACvVgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OtWtqQEfEMq7FgE9TVGRjGvlArc6PX/9oKpUdnJWcLc=;
	b=D19NbsGIkwUTSxYhy9uhnUg1TWsLoaQCTjmIoizaTEW4mfmVA7D26pzKJIj63cDPcB+W
	 OJ7MeTIhMe0Z0Bhww2Ex8Kk1i45oqHGj9gxVTGP945dBldDGETPFB6ND75WUi10BPOeqV
	 RIal7UI6XMdnUeO5/RT1lTi89ic4OpFiZ6nDlEk78rNeGBNPGBZXVC+tZHZ3QNpJEoUf/
	 jBJiIQMXARK5UtSYcRscOFUVajgDSi8ux/LEBJTF2MqI6H0q13SWr9cDkHxF2ZIyJGAF+
	 +84N/7UzubjZ8vlEhf7pcVOIxejYzsIf+Uwr8Gra/GKE0/xpY4pZTZaYUNovms0Tq2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=itj4lXxt;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE23606A335
	for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 16:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FE23606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=itj4lXxt
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bcb3cd4095so821539a91.0
        for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 08:32:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798561958; x=1799166758; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OtWtqQEfEMq7FgE9TVGRjGvlArc6PX/9oKpUdnJWcLc=;
        b=itj4lXxt5cFn20x6ykNpMQHQxPHjqVbza5lZNjbanvyLyrfiIYgvjOI0SlrwnhjDw2
         Xbgrh9awjBvpIUu3ERkma8fyPXsPZZeLIKVRUKlOLh/ZNV/S7yTEM1EoJjOBOOIQnNbk
         d58tR4tjN0X7AN550fd/YbUoYEfWd2uzvCO7O8FLR6xhOPJ0olZWXq3GFxvy6ajS0PiP
         Q+ekIaQ41jvMB5chrKvmJ8nn8l1wAXZ1Nz3l0L3Frj0snmm2hKpDcrT45OEZ7JOAw4Lb
         3epbSeaW7OFKA54K4iZEOZsUzOovjZEkOPJZZGOKd7shvpH/gX7WEg9/9Y9cpDABT2Rs
         r3pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561958; x=1799166758;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OtWtqQEfEMq7FgE9TVGRjGvlArc6PX/9oKpUdnJWcLc=;
        b=YxR/aTvkKQfy/GVYd6zNkXKPjCGcrz6rkqIlb9Ud9sj/i/ul72tMP9q1FwQHgZzI73
         QkWOiUeuflPSvRfFByZtmogPfINKBOpTb1ltw2PernmHtn6nhNHa+me6PdLQjX8wGUxz
         0GwOqhmuCHxSNG+lIkZKdczR8vqwzbCyjnFrshEr98JTHOMSThJJ0xghKBNXiuoJCm0n
         rmUUjIc4e4QA/1SkKLyoxkrBvn9luJWrRbXQBmebgDxaBa+YlQhB4cfR4Ti3zg7VXuW2
         WhPD7PmACt1nx/BVZ3xBuVO7YYvgtFx+ODd0om5WgBSNtfjAZ5FOybcFYY6Q90FaHGfi
         ycqQ==
X-Gm-Message-State: AB4q+uGAZL7Uqn5vflF/ClcSXmxGAcuEk5uC5ptLnYadMJfeHoMVvt+0
	etgd5cBmobOmuHun0Cr+a9kvu4hUR6KfJKaLJBIXatbTlHc1UjYmdd8MYMBOrOJF
X-Gm-Gg: AZFdTZc8veHpiG9YPMUa3GP9Q6Of8bzBp6MTkzzbyuA/AbeHo2/IlyLIx2ZLcl58nMJ
	tu+J3blEKU91bVSwJF8fS2ldXUJFDd5BTmvh8ldwZeFEGuqZXZsI3FzKfuk0tD7nZVv0BUjZi6q
	nhSbEgXM0XZrgRTKgGDGyGzgjya8C6TRabdWe9Rc8hOFTzj63d4+awLABO+/RnxvUY1NjtWuscb
	UgE0INeG/k7z5NBKPSd7OtbqT80D9jz99L06kmUamVwZ0VQhl4l1jhBWKURPW7s5jdHgFVe65ev
	vafUpMM7RMpW3QeThHlG/VvYbq0vsEiO9+KNMjgSQkKc/o2E0+J0sGQeZAh+0NXyPXgalPDvc0f
	xAsHhxtRDXkVGr4bRpMKiG14BgEFrkjgLOxZi7yyvyEkuVLL2E8RUYg0kwf8vOgCD1znLfjHNBp
	6re1nDFDJMRslAW8pVLsWT2h7vNQHTP9vlUaXtrd6CkOaytoK5dxQY82jHgPtGP8yMuwMJTTITb
	JicWo1xkOef7kWsUSczl0VUbE/n7eF7vrZ2OM0Cyhf9YUGhfFGSCQLR+5O5Lh4Vz658qfE0UHwc
	1Des6j9DKAXlXdFHTsUvTjWinY4f5Fafer1g/JGgMaVfxKWqxSrxnnIeOSrHL1jZgyyBouJV45D
	3hU53Ql0I5wXGntL264M44Op9OflG+HkpFZFinGhLSMkdZQqBwuclzpPgx9/O2iQ0cMInL+/Lek
	4=
X-Received: by 2002:a17:90b:2f4b:b0:3b5:a3:4424 with SMTP id 98e67ed59e1d1-3bbbb7c652fmr20080046a91.38.1798561957407;
        Tue, 29 Dec 2026 08:32:37 -0800 (PST)
Received: from fedora (n49-177-87-40.rdl1.qld.optusnet.com.au. [49.177.87.40])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm5184322a91.7.2026.12.29.08.32.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:32:36 -0800 (PST)
From: Ronnie Sahlberg <ronniesahlberg@gmail.com>
To: linux-nfs@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	selinux@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 01/14] SUNRPC: Add RPCSEC_GSSv3 label assertions to the server
Date: Wed, 30 Dec 2026 02:32:09 +1000
Message-ID: <20261229163222.2650404-2-ronniesahlberg@gmail.com>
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

RFC 7861 lets a client create child handles of an RPCSEC_GSS context
that assert the LSM label of the calling process. This is the server
side of Full Mode Labeled NFS (RFC 7204), where the server enforces MAC
too.

Accept version 3 credentials, and implement RPCSEC_GSS_CREATE and
RPCSEC_GSS_LIST for labels. A child handle is an rsc cache entry with
its own sequence window that shares its parent's GSS context. The
asserted label is stored as an LSM secid in the new svc_cred field
cr_label_secid. Nothing acts on it yet; a later patch makes nfsd do so.

A parent can have at most 1024 children. RFC 7861 sets no limit, but
each child pins memory for as long as the parent lives.

The gss3_label_policy module parameter says whether to believe a
client's label. The default, 0, refuses all labels. 1 accepts them from
any context, so any user with a ticket can claim any label. That is only
fit for testing, so it needs CONFIG_SUNRPC_GSS3_LABEL_TESTING, can only
be set at load time, and logs a warning.

Multi-principal authentication is added by a later patch. Channel
binding and structured privileges are not supported.

Signed-off-by: Ronnie Sahlberg <ronniesahlberg@gmail.com>
---
 .../admin-guide/kernel-parameters.txt         |  12 +
 include/linux/sunrpc/auth_gss.h               |  12 +-
 include/linux/sunrpc/msg_prot.h               |   7 +-
 include/linux/sunrpc/svcauth.h                |   3 +
 include/linux/sunrpc/xdr.h                    |   4 +
 net/sunrpc/Kconfig                            |  17 +
 net/sunrpc/auth_gss/svcauth_gss.c             | 611 +++++++++++++++++-
 7 files changed, 650 insertions(+), 16 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 62868c746143..4f2654f8facc 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -624,6 +624,18 @@ Kernel parameters
 			Format: <int> (must be >=0)
 			Default: 64
 
+	auth_rpcgss.gss3_label_policy=
+			[NFS] Whether the NFS server believes the label an
+			RPCSEC_GSSv3 client asserts (RFC 7861), which names
+			the LSM subject its request is made for.
+			Format: <int>
+			0: refuse every label assertion (the default).
+			1: believe a label asserted by anyone. Any user who
+			   can get a Kerberos ticket can then claim any
+			   label, so it is for testing only: it needs
+			   CONFIG_SUNRPC_GSS3_LABEL_TESTING and can only be
+			   set at boot or when the module loads.
+
 	bdev_allow_write_mounted=
 			Format: <bool>
 			Control the ability to open a mounted block device
diff --git a/include/linux/sunrpc/auth_gss.h b/include/linux/sunrpc/auth_gss.h
index 43e481aa347a..b72318c94d26 100644
--- a/include/linux/sunrpc/auth_gss.h
+++ b/include/linux/sunrpc/auth_gss.h
@@ -19,6 +19,7 @@
 #include <linux/sunrpc/gss_api.h>
 
 #define RPC_GSS_VERSION		1
+#define RPC_GSS_VERSION_3	3	/* RFC 7861 */
 
 #define MAXSEQ 0x80000000 /* maximum legal sequence number, from rfc 2203 */
 
@@ -26,7 +27,16 @@ enum rpc_gss_proc {
 	RPC_GSS_PROC_DATA = 0,
 	RPC_GSS_PROC_INIT = 1,
 	RPC_GSS_PROC_CONTINUE_INIT = 2,
-	RPC_GSS_PROC_DESTROY = 3
+	RPC_GSS_PROC_DESTROY = 3,
+	RPC_GSS_PROC_BIND_CHANNEL = 4,	/* RPCSEC_GSSv2, not used by v3 */
+	RPC_GSS_PROC_CREATE = 5,	/* RPCSEC_GSSv3 */
+	RPC_GSS_PROC_LIST = 6		/* RPCSEC_GSSv3 */
+};
+
+/* RFC 7861, Sections 2.7.1 and 2.7.2 */
+enum rgss3_assertion_type {
+	RGSS3_ASSERTION_LABEL = 0,
+	RGSS3_ASSERTION_PRIVS = 1
 };
 
 enum rpc_gss_svc {
diff --git a/include/linux/sunrpc/msg_prot.h b/include/linux/sunrpc/msg_prot.h
index ada17b57ca44..8c057cc63c00 100644
--- a/include/linux/sunrpc/msg_prot.h
+++ b/include/linux/sunrpc/msg_prot.h
@@ -79,7 +79,12 @@ enum rpc_auth_stat {
 	RPC_AUTH_FAILED = 7,		/* reason unknown */
 	/* RPCSEC_GSS errors */
 	RPCSEC_GSS_CREDPROBLEM = 13,	/* no credentials for user */
-	RPCSEC_GSS_CTXPROBLEM = 14	/* problem with context */
+	RPCSEC_GSS_CTXPROBLEM = 14,	/* problem with context */
+	/* RPCSEC_GSSv3 errors, RFC 7861 */
+	RPCSEC_GSS_INNER_CREDPROBLEM = 15,
+	RPCSEC_GSS_LABEL_PROBLEM = 16,
+	RPCSEC_GSS_PRIVILEGE_PROBLEM = 17,
+	RPCSEC_GSS_UNKNOWN_MESSAGE = 18
 };
 
 #define RPC_MAXNETNAMELEN	256
diff --git a/include/linux/sunrpc/svcauth.h b/include/linux/sunrpc/svcauth.h
index 4b92fec23a49..3bbaa3a0c14b 100644
--- a/include/linux/sunrpc/svcauth.h
+++ b/include/linux/sunrpc/svcauth.h
@@ -32,6 +32,8 @@ struct svc_cred {
 	char			*cr_principal;
 	char			*cr_targ_princ;
 	struct gss_api_mech	*cr_gss_mech;
+	/* LSM subject the client asserted with RPCSEC_GSSv3, or 0: */
+	u32			cr_label_secid;
 };
 
 static inline void init_svc_cred(struct svc_cred *cred)
@@ -41,6 +43,7 @@ static inline void init_svc_cred(struct svc_cred *cred)
 	cred->cr_principal = NULL;
 	cred->cr_targ_princ = NULL;
 	cred->cr_gss_mech = NULL;
+	cred->cr_label_secid = 0;
 }
 
 static inline void free_svc_cred(struct svc_cred *cred)
diff --git a/include/linux/sunrpc/xdr.h b/include/linux/sunrpc/xdr.h
index 46151478eecd..2e00498419fc 100644
--- a/include/linux/sunrpc/xdr.h
+++ b/include/linux/sunrpc/xdr.h
@@ -124,6 +124,10 @@ xdr_buf_init(struct xdr_buf *buf, void *start, size_t len)
 #define	rpc_autherr_failed	cpu_to_be32(RPC_AUTH_FAILED)
 #define	rpcsec_gsserr_credproblem	cpu_to_be32(RPCSEC_GSS_CREDPROBLEM)
 #define	rpcsec_gsserr_ctxproblem	cpu_to_be32(RPCSEC_GSS_CTXPROBLEM)
+#define	rpcsec_gsserr_inner_credproblem	cpu_to_be32(RPCSEC_GSS_INNER_CREDPROBLEM)
+#define	rpcsec_gsserr_label_problem	cpu_to_be32(RPCSEC_GSS_LABEL_PROBLEM)
+#define	rpcsec_gsserr_privilege_problem	cpu_to_be32(RPCSEC_GSS_PRIVILEGE_PROBLEM)
+#define	rpcsec_gsserr_unknown_message	cpu_to_be32(RPCSEC_GSS_UNKNOWN_MESSAGE)
 
 /*
  * Miscellaneous XDR helper functions
diff --git a/net/sunrpc/Kconfig b/net/sunrpc/Kconfig
index b48c45c57f9b..fe011d1cde4d 100644
--- a/net/sunrpc/Kconfig
+++ b/net/sunrpc/Kconfig
@@ -8,6 +8,23 @@ config SUNRPC_GSS
 	select OID_REGISTRY
 	depends on MULTIUSER
 
+config SUNRPC_GSS3_LABEL_TESTING
+	bool "RPCSEC_GSSv3: let any user assert any label (testing only)"
+	depends on SUNRPC_GSS
+	help
+	  An NFS server refuses RPCSEC_GSSv3 label assertions unless the
+	  auth_rpcgss module parameter gss3_label_policy says otherwise.
+
+	  Say Y to allow gss3_label_policy=1, which believes a label
+	  asserted on any established context. Any user who can get a
+	  Kerberos ticket can then claim any label, so mandatory access
+	  control on the server is meaningless: it is for testing clients
+	  and servers only. Even with Y, it must be set when auth_rpcgss
+	  loads or on the kernel command line, not later, and the module
+	  logs a warning when it is.
+
+	  If unsure, say N.
+
 config SUNRPC_BACKCHANNEL
 	bool
 	depends on SUNRPC
diff --git a/net/sunrpc/auth_gss/svcauth_gss.c b/net/sunrpc/auth_gss/svcauth_gss.c
index fc8fccbcfb3c..fb8207324b1d 100644
--- a/net/sunrpc/auth_gss/svcauth_gss.c
+++ b/net/sunrpc/auth_gss/svcauth_gss.c
@@ -7,7 +7,7 @@
  *
  * RPCSEC_GSS server authentication.
  * This implements RPCSEC_GSS as defined in rfc2203 (rpcsec_gss) and rfc2078
- * (gssapi)
+ * (gssapi), and the label assertions of RPCSEC_GSSv3 (rfc7861).
  *
  * The RPCSEC_GSS involves three stages:
  *  1/ context creation
@@ -44,6 +44,7 @@
 #include <linux/pagemap.h>
 #include <linux/user_namespace.h>
 #include <kunit/visibility.h>
+#include <linux/security.h>
 
 #include <linux/sunrpc/auth_gss.h>
 #include <linux/sunrpc/gss_err.h>
@@ -69,12 +70,19 @@
  */
 #define GSS_SCRATCH_SIZE GSS_MAX_CKSUMSIZE
 
+/* XID through credential: six words, cred flavor and length, cred body */
+#define GSS_MAX_RPCHDR_SIZE	(XDR_UNIT * 8 + RPC_MAX_AUTH_SIZE)
+
 struct gss_svc_data {
 	/* decoded gss client cred: */
 	struct rpc_gss_wire_cred	clcred;
 	u32				gsd_databody_offset;
 	struct rsc			*rsci;
 
+	/* v3 Reply verifiers cover the Call's header: a copy to change the type in */
+	u32				gsd_rpchdr_len;
+	__be32				gsd_rpchdr[GSS_MAX_RPCHDR_SIZE / XDR_UNIT];
+
 	/* for temporary results */
 	__be32				gsd_seq_num;
 	u8				gsd_scratch[GSS_SCRATCH_SIZE];
@@ -366,23 +374,46 @@ struct gss_svc_seq_data {
 	spinlock_t		sd_lock;
 };
 
+/*
+ * An RPCSEC_GSSv3 child handle (RFC 7861, Section 2) is an rsc of its
+ * own, with its own sequence window and credential, that borrows the
+ * GSS context of the parent it was created from. It holds a reference
+ * on the parent, and it stops working when the parent is destroyed or
+ * expires.
+ */
 struct rsc {
 	struct cache_head	h;
 	struct xdr_netobj	handle;
 	struct svc_cred		cred;
 	struct gss_svc_seq_data	seqdata;
-	struct gss_ctx		*mechctx;
+	struct gss_ctx		*mechctx;	/* the parent's, for a child */
+	struct rsc		*parent;	/* NULL unless a v3 child */
+	atomic_t		nchildren;	/* for a parent: children alive */
 	struct rcu_head		rcu_head;
 };
 
 static struct rsc *rsc_update(struct cache_detail *cd, struct rsc *new, struct rsc *old);
 static struct rsc *rsc_lookup(struct cache_detail *cd, struct rsc *item);
 
+static void rsc_put(struct kref *ref);
+
+/* Drop what an rsc owns: a child does not own its mechctx. */
+static void rsc_release_ctx(struct rsc *rsci)
+{
+	if (rsci->parent) {
+		rsci->mechctx = NULL;
+		atomic_dec(&rsci->parent->nchildren);
+		kref_put(&rsci->parent->h.ref, rsc_put);
+		rsci->parent = NULL;
+	} else if (rsci->mechctx) {
+		gss_delete_sec_context(&rsci->mechctx);
+	}
+}
+
 static void rsc_free(struct rsc *rsci)
 {
 	kfree(rsci->handle.data);
-	if (rsci->mechctx)
-		gss_delete_sec_context(&rsci->mechctx);
+	rsc_release_ctx(rsci);
 	free_svc_cred(&rsci->cred);
 }
 
@@ -398,8 +429,7 @@ static void rsc_put(struct kref *ref)
 {
 	struct rsc *rsci = container_of(ref, struct rsc, h.ref);
 
-	if (rsci->mechctx)
-		gss_delete_sec_context(&rsci->mechctx);
+	rsc_release_ctx(rsci);
 	free_svc_cred(&rsci->cred);
 	call_rcu(&rsci->rcu_head, rsc_free_rcu);
 }
@@ -430,6 +460,8 @@ rsc_init(struct cache_head *cnew, struct cache_head *ctmp)
 	new->handle.data = tmp->handle.data;
 	tmp->handle.data = NULL;
 	new->mechctx = NULL;
+	new->parent = NULL;
+	atomic_set(&new->nchildren, 0);
 	init_svc_cred(&new->cred);
 }
 
@@ -441,6 +473,8 @@ update_rsc(struct cache_head *cnew, struct cache_head *ctmp)
 
 	new->mechctx = tmp->mechctx;
 	tmp->mechctx = NULL;
+	new->parent = tmp->parent;
+	tmp->parent = NULL;
 	memset(&new->seqdata, 0, sizeof(new->seqdata));
 	spin_lock_init(&new->seqdata.sd_lock);
 	new->cred = tmp->cred;
@@ -638,6 +672,14 @@ gss_svc_searchbyctx(struct cache_detail *cd, struct xdr_netobj *handle)
 		return NULL;
 	if (cache_check(cd, &found->h, NULL))
 		return NULL;
+	/* RFC 7861: a child handle dies with its parent. */
+	if (found->parent &&
+	    (test_bit(CACHE_CLEANED, &found->parent->h.flags) ||
+	     cache_is_expired(cd, &found->parent->h))) {
+		sunrpc_cache_unhash(cd, &found->h);
+		cache_put(&found->h, cd);
+		return NULL;
+	}
 	return found;
 }
 
@@ -782,6 +824,65 @@ svcauth_gss_encode_verf(struct svc_rqst *rqstp, struct gss_ctx *ctx_id, u32 seq)
 	return false;
 }
 
+/*
+ * Keep a copy of an RPCSEC_GSSv3 Call's header, from the XID through
+ * the credential, with the message type already changed to REPLY.
+ */
+static bool
+svcauth_gss3_save_rpchdr(struct svc_rqst *rqstp, __be32 *rpcstart)
+{
+	struct gss_svc_data *gsd = rqstp->rq_auth_data;
+	size_t len = (u8 *)rqstp->rq_arg_stream.p - (u8 *)rpcstart;
+
+	if (len > sizeof(gsd->gsd_rpchdr))
+		return false;
+	memcpy(gsd->gsd_rpchdr, rpcstart, len);
+	gsd->gsd_rpchdr[1] = rpc_reply;
+	gsd->gsd_rpchdr_len = len;
+	return true;
+}
+
+/*
+ * RFC 7861, Section 2.3: the verifier of an RPCSEC_GSSv3 Reply is a MIC
+ * over the Call's header with the message type changed to REPLY, rather
+ * than over the sequence number. A child handle and its parent share a
+ * GSS context and may use the same sequence numbers, so a MIC over the
+ * sequence number alone would let one's Reply pass for the other's.
+ */
+static bool
+svcauth_gss3_encode_verf(struct svc_rqst *rqstp, struct gss_ctx *ctx_id)
+{
+	struct gss_svc_data	*gsd = rqstp->rq_auth_data;
+	u32			maj_stat;
+	struct xdr_buf		verf_data;
+	struct xdr_netobj	checksum;
+	struct kvec		iov;
+
+	iov.iov_base = gsd->gsd_rpchdr;
+	iov.iov_len = gsd->gsd_rpchdr_len;
+	xdr_buf_from_iov(&iov, &verf_data);
+
+	checksum.data = gsd->gsd_scratch;
+	maj_stat = gss_get_mic(ctx_id, &verf_data, &checksum);
+	if (maj_stat != GSS_S_COMPLETE) {
+		trace_rpcgss_svc_get_mic(rqstp, maj_stat);
+		return false;
+	}
+
+	return xdr_stream_encode_opaque_auth(&rqstp->rq_res_stream, RPC_AUTH_GSS,
+					     checksum.data, checksum.len) > 0;
+}
+
+/* The Reply verifier for a Call made on an established context. */
+static bool
+svcauth_gss_encode_reply_verf(struct svc_rqst *rqstp, struct gss_ctx *ctx_id,
+			      struct rpc_gss_wire_cred *gc)
+{
+	if (gc->gc_v == RPC_GSS_VERSION_3)
+		return svcauth_gss3_encode_verf(rqstp, ctx_id);
+	return svcauth_gss_encode_verf(rqstp, ctx_id, gc->gc_seq);
+}
+
 struct gss_domain {
 	struct auth_domain	h;
 	u32			pseudoflavor;
@@ -1634,6 +1735,441 @@ svcauth_gss_decode_credbody(struct xdr_stream *xdr,
 }
 EXPORT_SYMBOL_IF_KUNIT(svcauth_gss_decode_credbody);
 
+/*
+ * RPCSEC_GSSv3 (RFC 7861)
+ *
+ * A client that holds an established context (the parent) can ask for
+ * a child handle bound to assertions about the caller. The only
+ * assertion supported here is a label: the LSM subject label of the
+ * client process a request is made for. Requests made on the child
+ * carry that label to the upper layer protocol in svc_cred, so that it
+ * can act as that subject ("Full Mode" Labeled NFS).
+ *
+ * Whether to believe a client's label is server policy:
+ *   0: refuse every label assertion (the default)
+ *   1: accept a label from any established context. Any user who can
+ *      get a ticket can then claim any label, so this is for testing
+ *      only: it needs CONFIG_SUNRPC_GSS3_LABEL_TESTING, and can only be
+ *      set when the module loads.
+ */
+#define GSS3_LABEL_POLICY_REFUSE	0
+#define GSS3_LABEL_POLICY_ANY		1
+
+static unsigned int gss3_label_policy;
+/* Set once the module has loaded: policy 1 can no longer be chosen */
+static bool gss3_label_policy_locked;
+
+static int gss3_label_policy_set(const char *val,
+				 const struct kernel_param *kp)
+{
+	unsigned int policy;
+	int ret;
+
+	ret = kstrtouint(val, 0, &policy);
+	if (ret)
+		return ret;
+	switch (policy) {
+	case GSS3_LABEL_POLICY_REFUSE:
+		break;
+	case GSS3_LABEL_POLICY_ANY:
+		if (!IS_ENABLED(CONFIG_SUNRPC_GSS3_LABEL_TESTING))
+			return -EINVAL;
+		if (READ_ONCE(gss3_label_policy_locked))
+			return -EPERM;
+		break;
+	default:
+		return -EINVAL;
+	}
+	WRITE_ONCE(gss3_label_policy, policy);
+	return 0;
+}
+
+static const struct kernel_param_ops gss3_label_policy_ops = {
+	.set	= gss3_label_policy_set,
+	.get	= param_get_uint,
+};
+module_param_cb(gss3_label_policy, &gss3_label_policy_ops,
+		&gss3_label_policy, 0644);
+#if IS_ENABLED(CONFIG_SUNRPC_GSS3_LABEL_TESTING)
+#define GSS3_LABEL_POLICY_1_DESC \
+	", 1 accept from any context (testing only, at load only)"
+#else
+#define GSS3_LABEL_POLICY_1_DESC ""
+#endif
+MODULE_PARM_DESC(gss3_label_policy,
+		 "RPCSEC_GSSv3 label assertions: 0 refuse"
+		 GSS3_LABEL_POLICY_1_DESC);
+
+/* The same bound as NFSv4.2 puts on a sec_label attribute */
+#define GSS3_MAX_LABEL_LEN	2048
+#define GSS3_MAX_ASSERTIONS	16
+#define GSS3_MAX_LIST_ITEMS	16
+
+/* The LSM's own context string, as in the NFSv4.2 sec_label attribute */
+#define GSS3_LFS_LINUX		0
+
+/* "GSS3" and a counter: no collision with handles from gss-proxy (8 bytes) */
+#define GSS3_CHILD_HANDLE_LEN	12
+/* Not in RFC 7861: bounds the memory one context set-up can cost */
+#define GSS3_MAX_CHILDREN	1024
+static atomic64_t gss3_child_counter;
+
+struct gss3_label {
+	u32	lfs;
+	u32	pi;
+	u32	len;
+	void	*data;
+};
+
+static int gss3_copy_cred(struct svc_cred *dst, const struct svc_cred *src)
+{
+	dst->cr_uid = src->cr_uid;
+	dst->cr_gid = src->cr_gid;
+	dst->cr_flavor = src->cr_flavor;
+	if (src->cr_group_info)
+		dst->cr_group_info = get_group_info(src->cr_group_info);
+	if (src->cr_gss_mech)
+		dst->cr_gss_mech = gss_mech_get(src->cr_gss_mech);
+	dst->cr_raw_principal = kstrdup(src->cr_raw_principal, GFP_KERNEL);
+	dst->cr_principal = kstrdup(src->cr_principal, GFP_KERNEL);
+	dst->cr_targ_princ = kstrdup(src->cr_targ_princ, GFP_KERNEL);
+	if ((src->cr_raw_principal && !dst->cr_raw_principal) ||
+	    (src->cr_principal && !dst->cr_principal) ||
+	    (src->cr_targ_princ && !dst->cr_targ_princ))
+		return -ENOMEM;
+	dst->cr_label_secid = src->cr_label_secid;
+	return 0;
+}
+
+/*
+ * Make a child of @parent for the subject @secid, and return its
+ * handle in @handle, which has room for GSS3_CHILD_HANDLE_LEN bytes.
+ */
+static int gss3_create_child(struct cache_detail *cd, struct rsc *parent,
+			     u32 secid, u8 *handle)
+{
+	struct rsc rsci, *rscp = NULL;
+	u64 counter;
+	int status;
+
+	if (atomic_inc_return(&parent->nchildren) > GSS3_MAX_CHILDREN) {
+		atomic_dec(&parent->nchildren);
+		return -ENOSPC;
+	}
+
+	/* From here on, rsc_free() drops the count with the reference */
+	memset(&rsci, 0, sizeof(rsci));
+	cache_get(&parent->h);
+	rsci.parent = parent;
+	rsci.mechctx = parent->mechctx;
+
+	status = -ENOMEM;
+	counter = atomic64_inc_return(&gss3_child_counter);
+	memcpy(handle, "GSS3", 4);
+	memcpy(handle + 4, &counter, sizeof(counter));
+	if (dup_to_netobj(&rsci.handle, handle, GSS3_CHILD_HANDLE_LEN))
+		goto out;
+	rscp = rsc_lookup(cd, &rsci);
+	if (!rscp)
+		goto out;
+	if (gss3_copy_cred(&rsci.cred, &parent->cred))
+		goto out;
+	rsci.cred.cr_label_secid = secid;
+	rsci.h.expiry_time = parent->h.expiry_time;
+
+	rscp = rsc_update(cd, &rsci, rscp);
+	status = 0;
+out:
+	rsc_free(&rsci);
+	if (rscp)
+		cache_put(&rscp->h, cd);
+	else
+		status = -ENOMEM;
+	return status;
+}
+
+/*
+ *	struct rgss3_label {
+ *		rgss3_lfs	rl_lfs;
+ *		opaque		rl_label<>;
+ *	};
+ *
+ *	struct rgss3_lfs {
+ *		unsigned int	rlf_lfs_id;
+ *		unsigned int	rlf_pi_id;
+ *	};
+ */
+static bool gss3_decode_label(struct xdr_stream *xdr, struct gss3_label *label)
+{
+	ssize_t len;
+
+	if (xdr_stream_decode_u32(xdr, &label->lfs) < 0)
+		return false;
+	if (xdr_stream_decode_u32(xdr, &label->pi) < 0)
+		return false;
+	len = xdr_stream_decode_opaque_inline(xdr, &label->data,
+					      GSS3_MAX_LABEL_LEN);
+	if (len < 0)
+		return false;
+	label->len = len;
+	return true;
+}
+
+static bool gss3_encode_label(struct xdr_stream *xdr,
+			      const struct gss3_label *label)
+{
+	if (xdr_stream_encode_u32(xdr, label->lfs) < 0)
+		return false;
+	if (xdr_stream_encode_u32(xdr, label->pi) < 0)
+		return false;
+	return xdr_stream_encode_opaque(xdr, label->data, label->len) >= 0;
+}
+
+/* Turn an asserted label into an LSM secid, or return false. */
+static bool gss3_accept_label(const struct gss3_label *label, u32 *secid)
+{
+	char *ctx;
+	int err;
+
+	if (READ_ONCE(gss3_label_policy) != GSS3_LABEL_POLICY_ANY)
+		return false;
+	if (label->lfs != GSS3_LFS_LINUX || !label->len)
+		return false;
+	/* Smack ignores the length: pass a terminated copy, and refuse embedded NULs */
+	if (memchr(label->data, '\0', label->len))
+		return false;
+	ctx = kmemdup_nul(label->data, label->len, GFP_KERNEL);
+	if (!ctx)
+		return false;
+	err = security_secctx_to_secid(ctx, label->len, secid);
+	kfree(ctx);
+	return !err && *secid != 0;
+}
+
+/*
+ * RFC 7861, Section 2.7.1
+ *
+ *	struct rgss3_create_args {
+ *		rgss3_gss_mp_auth    *rca_mp_auth;
+ *		rgss3_chan_binding   *rca_chan_bind_mic;
+ *		rgss3_assertion_u    rca_assertions<>;
+ *	};
+ *
+ *	struct rgss3_create_res {
+ *		opaque               rcr_handle<>;
+ *		rgss3_gss_mp_auth    *rcr_mp_auth;
+ *		rgss3_chan_binding   *rcr_chan_bind_mic;
+ *		rgss3_assertion_u    rcr_assertions<>;
+ *	};
+ *
+ *	union rgss3_assertion_u switch (rgss3_assertion_type atype) {
+ *	case LABEL:
+ *		rgss3_label  rau_label;
+ *	case PRIVS:
+ *		rgss3_privs  rau_privs;
+ *	default:
+ *		opaque       rau_ext<>;
+ *	};
+ *
+ * Multi-principal authentication is not supported yet. Channel binding
+ * is not supported, which the server shows by leaving it out of the
+ * result. At most one label may be asserted, and other assertions, such
+ * as structured privileges, are refused.
+ */
+static enum svc_auth_status
+svcauth_gss3_proc_create(struct svc_rqst *rqstp, struct rsc *parent)
+{
+	struct sunrpc_net *sn = net_generic(SVC_NET(rqstp), sunrpc_net_id);
+	struct xdr_stream *xdr = &rqstp->rq_arg_stream;
+	struct xdr_stream *res = &rqstp->rq_res_stream;
+	struct gss3_label label = { };
+	u8 handle[GSS3_CHILD_HANDLE_LEN];
+	bool have_label = false;
+	u32 present, count, atype, i;
+	u32 secid = 0;
+	void *opaque;
+
+	/* rca_mp_auth */
+	if (xdr_stream_decode_bool(xdr, &present) < 0)
+		return SVC_GARBAGE;
+	if (present) {
+		rqstp->rq_auth_stat = rpcsec_gsserr_inner_credproblem;
+		return SVC_DENIED;
+	}
+
+	/* rca_chan_bind_mic: ignored, so left out of the result */
+	if (xdr_stream_decode_bool(xdr, &present) < 0)
+		return SVC_GARBAGE;
+	if (present &&
+	    xdr_stream_decode_opaque_inline(xdr, &opaque, RPC_MAX_AUTH_SIZE) < 0)
+		return SVC_GARBAGE;
+
+	/* rca_assertions */
+	if (xdr_stream_decode_u32(xdr, &count) < 0)
+		return SVC_GARBAGE;
+	if (count > GSS3_MAX_ASSERTIONS)
+		return SVC_GARBAGE;
+	for (i = 0; i < count; i++) {
+		if (xdr_stream_decode_u32(xdr, &atype) < 0)
+			return SVC_GARBAGE;
+		switch (atype) {
+		case RGSS3_ASSERTION_LABEL:
+			if (have_label) {
+				rqstp->rq_auth_stat = rpcsec_gsserr_label_problem;
+				return SVC_DENIED;
+			}
+			if (!gss3_decode_label(xdr, &label))
+				return SVC_GARBAGE;
+			have_label = true;
+			break;
+		default:
+			rqstp->rq_auth_stat = rpcsec_gsserr_unknown_message;
+			return SVC_DENIED;
+		}
+	}
+
+	if (have_label && !gss3_accept_label(&label, &secid)) {
+		rqstp->rq_auth_stat = rpcsec_gsserr_label_problem;
+		return SVC_DENIED;
+	}
+
+	if (gss3_create_child(sn->rsc_cache, parent, secid, handle)) {
+		rqstp->rq_auth_stat = rpc_autherr_failed;
+		return SVC_DENIED;
+	}
+
+	if (xdr_stream_encode_opaque(res, handle, sizeof(handle)) < 0)
+		return SVC_GARBAGE;
+	if (xdr_stream_encode_bool(res, false) < 0)	/* rcr_mp_auth */
+		return SVC_GARBAGE;
+	if (xdr_stream_encode_bool(res, false) < 0)	/* rcr_chan_bind_mic */
+		return SVC_GARBAGE;
+	if (xdr_stream_encode_u32(res, have_label ? 1 : 0) < 0)
+		return SVC_GARBAGE;
+	if (have_label) {
+		if (xdr_stream_encode_u32(res, RGSS3_ASSERTION_LABEL) < 0)
+			return SVC_GARBAGE;
+		if (!gss3_encode_label(res, &label))
+			return SVC_GARBAGE;
+	}
+	return SVC_COMPLETE;
+}
+
+/*
+ * RFC 7861, Section 2.7.2
+ *
+ *	struct rgss3_list_args {
+ *		rgss3_list_item      rla_list_what<>;
+ *	};
+ *
+ *	union rgss3_list_item_u switch (rgss3_list_item itype) {
+ *	case LABEL:
+ *		rgss3_label          rli_labels<>;
+ *	case PRIVS:
+ *		rgss3_privs          rli_privs<>;
+ *	default:
+ *		opaque               rli_ext<>;
+ *	};
+ *
+ *	typedef rgss3_list_item_u rgss3_list_res<>;
+ *
+ * The labels listed are the label format specifiers the server accepts,
+ * with an empty label.
+ */
+static enum svc_auth_status
+svcauth_gss3_proc_list(struct svc_rqst *rqstp)
+{
+	struct xdr_stream *xdr = &rqstp->rq_arg_stream;
+	struct xdr_stream *res = &rqstp->rq_res_stream;
+	const struct gss3_label lfs = { .lfs = GSS3_LFS_LINUX };
+	u32 count, itype, i;
+
+	if (xdr_stream_decode_u32(xdr, &count) < 0)
+		return SVC_GARBAGE;
+	if (count > GSS3_MAX_LIST_ITEMS)
+		return SVC_GARBAGE;
+	if (xdr_stream_encode_u32(res, count) < 0)
+		return SVC_GARBAGE;
+	for (i = 0; i < count; i++) {
+		if (xdr_stream_decode_u32(xdr, &itype) < 0)
+			return SVC_GARBAGE;
+		if (xdr_stream_encode_u32(res, itype) < 0)
+			return SVC_GARBAGE;
+		switch (itype) {
+		case RGSS3_ASSERTION_LABEL:
+			if (READ_ONCE(gss3_label_policy) != GSS3_LABEL_POLICY_ANY) {
+				if (xdr_stream_encode_u32(res, 0) < 0)
+					return SVC_GARBAGE;
+				break;
+			}
+			if (xdr_stream_encode_u32(res, 1) < 0)
+				return SVC_GARBAGE;
+			if (!gss3_encode_label(res, &lfs))
+				return SVC_GARBAGE;
+			break;
+		default:
+			/* No privileges; an empty rli_ext for anything else */
+			if (xdr_stream_encode_u32(res, 0) < 0)
+				return SVC_GARBAGE;
+		}
+	}
+	return SVC_COMPLETE;
+}
+
+/*
+ * RPCSEC_GSS_CREATE and RPCSEC_GSS_LIST are made on an established
+ * context like a DESTROY, but carry call data that is protected like
+ * the body of a DATA request, and so is their reply.
+ */
+static enum svc_auth_status
+svcauth_gss3_proc_control(struct svc_rqst *rqstp, struct rsc *rsci,
+			  struct rpc_gss_wire_cred *gc)
+{
+	struct gss_svc_data *svcdata = rqstp->rq_auth_data;
+	struct xdr_stream *res = &rqstp->rq_res_stream;
+
+	/* RFC 7861, Section 2.7: never with rpc_gss_svc_none */
+	if (gc->gc_svc != RPC_GSS_SVC_INTEGRITY &&
+	    gc->gc_svc != RPC_GSS_SVC_PRIVACY) {
+		rqstp->rq_auth_stat = rpc_autherr_tooweak;
+		return SVC_DENIED;
+	}
+	/* RFC 7861, Section 2: a child cannot be a parent */
+	if (gc->gc_proc == RPC_GSS_PROC_CREATE && rsci->parent) {
+		rqstp->rq_auth_stat = rpcsec_gsserr_credproblem;
+		return SVC_DENIED;
+	}
+
+	rqstp->rq_auth_stat = rpcsec_gsserr_ctxproblem;
+	if (!svcauth_gss3_encode_verf(rqstp, rsci->mechctx))
+		return SVC_DENIED;
+	if (!svcxdr_set_accept_stat(rqstp))
+		return SVC_DENIED;
+
+	svcdata->gsd_databody_offset = xdr_stream_pos(res);
+	/* placeholders for body length and seq. number: */
+	xdr_reserve_space(res, XDR_UNIT * 2);
+	rqstp->rq_auth_stat = rpc_autherr_badcred;
+	if (gc->gc_svc == RPC_GSS_SVC_INTEGRITY) {
+		if (svcauth_gss_unwrap_integ(rqstp, gc->gc_seq, rsci->mechctx))
+			return SVC_GARBAGE;
+		svcxdr_set_auth_slack(rqstp, RPC_MAX_AUTH_SIZE);
+	} else {
+		if (svcauth_gss_unwrap_priv(rqstp, gc->gc_seq, rsci->mechctx))
+			return SVC_GARBAGE;
+		svcxdr_set_auth_slack(rqstp, RPC_MAX_AUTH_SIZE * 2);
+	}
+
+	/* svcauth_gss_release() wraps the result with this context */
+	svcdata->rsci = rsci;
+	cache_get(&rsci->h);
+
+	rqstp->rq_auth_stat = rpc_auth_ok;
+	if (gc->gc_proc == RPC_GSS_PROC_CREATE)
+		return svcauth_gss3_proc_create(rqstp, rsci);
+	return svcauth_gss3_proc_list(rqstp);
+}
+
 /**
  * svcauth_gss_accept - Decode and validate incoming RPC_AUTH_GSS credential
  * @rqstp: RPC transaction
@@ -1670,8 +2206,16 @@ svcauth_gss_accept(struct svc_rqst *rqstp)
 	rqstp->rq_auth_stat = rpc_autherr_badcred;
 	if (!svcauth_gss_decode_credbody(&rqstp->rq_arg_stream, gc, &rpcstart))
 		goto auth_err;
-	if (gc->gc_v != RPC_GSS_VERSION)
+	switch (gc->gc_v) {
+	case RPC_GSS_VERSION:
+		break;
+	case RPC_GSS_VERSION_3:
+		if (!svcauth_gss3_save_rpchdr(rqstp, rpcstart))
+			goto auth_err;
+		break;
+	default:
 		goto auth_err;
+	}
 
 	switch (gc->gc_proc) {
 	case RPC_GSS_PROC_INIT:
@@ -1679,6 +2223,12 @@ svcauth_gss_accept(struct svc_rqst *rqstp)
 		if (rqstp->rq_proc != 0)
 			goto auth_err;
 		return svcauth_gss_proc_init(rqstp, gc);
+	case RPC_GSS_PROC_BIND_CHANNEL:
+	case RPC_GSS_PROC_CREATE:
+	case RPC_GSS_PROC_LIST:
+		if (gc->gc_v != RPC_GSS_VERSION_3)
+			goto unknown_proc;
+		fallthrough;
 	case RPC_GSS_PROC_DESTROY:
 		if (rqstp->rq_proc != 0)
 			goto auth_err;
@@ -1688,6 +2238,9 @@ svcauth_gss_accept(struct svc_rqst *rqstp)
 		rsci = gss_svc_searchbyctx(sn->rsc_cache, &gc->gc_ctx);
 		if (!rsci)
 			goto auth_err;
+		/* A v3 child handle is not valid with an older version. */
+		if (rsci->parent && gc->gc_v != RPC_GSS_VERSION_3)
+			goto auth_err;
 		switch (svcauth_gss_verify_header(rqstp, rsci, rpcstart, gc)) {
 		case SVC_OK:
 			break;
@@ -1698,16 +2251,32 @@ svcauth_gss_accept(struct svc_rqst *rqstp)
 		}
 		break;
 	default:
-		if (rqstp->rq_proc != 0)
-			goto auth_err;
-		rqstp->rq_auth_stat = rpc_autherr_rejectedcred;
-		goto auth_err;
+		goto unknown_proc;
 	}
 
 	/* now act upon the command: */
 	switch (gc->gc_proc) {
+	case RPC_GSS_PROC_BIND_CHANNEL:
+		/* RFC 7861, Section 2.5 */
+		rqstp->rq_auth_stat = rpcsec_gsserr_ctxproblem;
+		if (!svcauth_gss3_encode_verf(rqstp, rsci->mechctx))
+			goto auth_err;
+		if (!svcxdr_set_accept_stat(rqstp))
+			goto auth_err;
+		*rqstp->rq_accept_statp = rpc_proc_unavail;
+		goto complete;
+	case RPC_GSS_PROC_CREATE:
+	case RPC_GSS_PROC_LIST:
+		switch (svcauth_gss3_proc_control(rqstp, rsci, gc)) {
+		case SVC_COMPLETE:
+			goto complete;
+		case SVC_GARBAGE:
+			goto garbage_args;
+		default:
+			goto auth_err;
+		}
 	case RPC_GSS_PROC_DESTROY:
-		if (!svcauth_gss_encode_verf(rqstp, rsci->mechctx, gc->gc_seq))
+		if (!svcauth_gss_encode_reply_verf(rqstp, rsci->mechctx, gc))
 			goto auth_err;
 		if (!svcxdr_set_accept_stat(rqstp))
 			goto auth_err;
@@ -1716,7 +2285,7 @@ svcauth_gss_accept(struct svc_rqst *rqstp)
 		goto complete;
 	case RPC_GSS_PROC_DATA:
 		rqstp->rq_auth_stat = rpcsec_gsserr_ctxproblem;
-		if (!svcauth_gss_encode_verf(rqstp, rsci->mechctx, gc->gc_seq))
+		if (!svcauth_gss_encode_reply_verf(rqstp, rsci->mechctx, gc))
 			goto auth_err;
 		if (!svcxdr_set_accept_stat(rqstp))
 			goto auth_err;
@@ -1756,6 +2325,11 @@ svcauth_gss_accept(struct svc_rqst *rqstp)
 		trace_rpcgss_svc_authenticate(rqstp, gc);
 		goto out;
 	}
+unknown_proc:
+	if (rqstp->rq_proc != 0)
+		goto auth_err;
+	rqstp->rq_auth_stat = rpc_autherr_rejectedcred;
+	goto auth_err;
 garbage_args:
 	ret = SVC_GARBAGE;
 	goto out;
@@ -1977,8 +2551,14 @@ svcauth_gss_release(struct svc_rqst *rqstp)
 	if (rqstp->rq_auth_stat != rpc_auth_ok)
 		goto out;
 	gc = &gsd->clcred;
-	if (gc->gc_proc != RPC_GSS_PROC_DATA)
+	switch (gc->gc_proc) {
+	case RPC_GSS_PROC_DATA:
+	case RPC_GSS_PROC_CREATE:
+	case RPC_GSS_PROC_LIST:
+		break;
+	default:
 		goto out;
+	}
 
 	switch (gc->gc_svc) {
 	case RPC_GSS_SVC_NONE:
@@ -2156,6 +2736,9 @@ gss_svc_shutdown_net(struct net *net)
 int
 gss_svc_init(void)
 {
+	WRITE_ONCE(gss3_label_policy_locked, true);
+	if (READ_ONCE(gss3_label_policy) == GSS3_LABEL_POLICY_ANY)
+		pr_warn("auth_rpcgss: gss3_label_policy=1: RPCSEC_GSSv3 labels are accepted from any user, who can claim any label: for testing only\n");
 	return svc_auth_register(RPC_AUTH_GSS, &svcauthops_gss);
 }
 

base-commit: e6c387805d69fbaf0af7e9243900f8e16aa1e302
-- 
2.56.0


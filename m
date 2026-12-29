Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562002;
	b=z9SSQCvnrFhY4ktC1Q/Gd2gdk08MKAYz172Efvh4bbTTIGUgqf9//slkiBIVJxKDioEA
	 1d1cBeewbHHCyuMoGJ7xkZG8sExd5PEjZsIO3Uae0+/3jczqogfHVG2Pz+QxO0yfOpKh2
	 RRM4kpKrHOIIuKZE2PF1YnZe0fmvOcH6CYRz1wtBe+m0q9GGizqAuiy4nUVgtHH02VE+D
	 Hfbtdyr0dIuSfwxKD+CvBmEJVlL8XVLZi1QqSglJuyk60/kxDmqSdsSLx0dvi9eBZhqih
	 v7jGWJlq2AiKlw3Eipjh6k6NlGHNp2iyGKlxADtul/yFM77TSfuy9HTiBX7aJH7/FQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RvrQrRAwYO+Ioge1j2R7uUf32Dg/1Snirr06nXu102g=;
	b=YcWQPetfMXevX+OQpvph/bng1uIo7rirOCRqDDAr3evkwmAWafSCZVwhkpifCdhs7EI7
	 R5cWlt+DmIkYSH1JTUAemALh/6NzHFrU5vJ8tEKtkpKbpdZM9rSTJYXB1gZlSZR8x2Mzn
	 6VPYyVWsVpdpV2EgCQMPYYM0sgWfvBY7lwDZIOTQYl/9qgZyhTu+2V0sHDN50V9YCxQa0
	 IVvn1xj4OvZNhBllwMGKArw7OYF5uX5DCwkBZL7KnFRfGwwOqjRVhVj+PxvMnzGbYHoLq
	 jHTTj0ovjbb4ahCXZTGfwhqs+Ocyoe3f1d+yMK63ing4iZPfJT+Ecv+lflTwAnVwsXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=duO8+JRt;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 151F3606A682
	for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 16:33:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 151F3606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=duO8+JRt
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bb7f66702fso2940251a91.2
        for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 08:33:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798562000; x=1799166800; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RvrQrRAwYO+Ioge1j2R7uUf32Dg/1Snirr06nXu102g=;
        b=duO8+JRtClROiVi9Zy2aHPVlOaY6ajKfCzGb3kgIlQVuTgMOEUAjBWqV6VPtl0WHbK
         xh6c9RoMcLiXY99UIYGvrVtLeG3A76LybpufdEtHix4lQtDstZHHW+VN1NdbjjkUPgUH
         tRFX1p9IxcLZQI4r6ITWwQeozuRESXkrYUcyK7/kdN+/HYBGHr6vJUxH79tqmfCYo15p
         2rVQBr9iCaPkPpIu/b9yN+vGXEIRSE97xM0j3VH0MZmIJQabMbAoxc1DdAK0HeaLB1tI
         crKUHLqKE2R3FjiZzfiNu5NNfYhCrfnDpPsKZKeJUTfeXsZdUCwbonMlemtp9E99Nedy
         Ehtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562000; x=1799166800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RvrQrRAwYO+Ioge1j2R7uUf32Dg/1Snirr06nXu102g=;
        b=qNdJo9iRTO0DMqumMO+B1EkZ1G3nNND+xxHJOQVN3NgS19FbOSZjg277r1ls9/K989
         AZbe/uZdoGuAk2hZ0D4u/5MctuPAfrP1bvzQg55oVafd+EnU3d8vDdkr2+2hAhn24Kuk
         j4xM6hYUV9e0ZrYPgEaNTI2h7Edc7xsMzkfvMV/Hc7vXfJsJxdRSqekqZqATfKgy+u5Y
         1vifFRifEzZpIuJwaK/IqxQXRe1aSsgjQEjgVPxJb5UZyxO0Y30QRik0zw/v06r4EdkV
         t9DqBMzTzb3xFzIqD7vlUQrNSq448b2+q02vqht5oc7Sw4EhAgSP2F18vKYfkEHEReb2
         GFqQ==
X-Gm-Message-State: AB4q+uFCT6/Ohz8i/q88kQJ7bsNGNmZTdKaTSSt6nVIEi3ElrpRoc69F
	yAScWgpGHntJ/usY9oWQggYMCvT8+xSAkyWVHrMe3p9QXe1YV/4byu+esxFFk6X/
X-Gm-Gg: AZFdTZeICbqhxUGLHWrcHawbVZhnr/+MqyRdy8IonErhZMc3FUaI0XWR2IkQmXZVIJ7
	hBw2x9Dgd7PUMBAZHap49EvUOqFUL1uHGUh8WIYx0Ddzc6c7Ym+n5JBI15bQBQ2gUb2N7PLujk+
	XAjsrW3w8znjGjo8i5MqTXJ6QOfDJqkKrBK9c3DBXlzLy57TzxWGm8R6zeDbU39GDIOcZ0k+N61
	NknlQBgdpAt8YNhZwO7TV8ZTZimR2Rs0eUxS+4Y5liBHPwFazUfVR1+DX68AbWmr0XOyooI7oJD
	21xM6x8mrZ5caVicYjbbknacP5fUN4EYYj3kRX9/kkhfPJ2nFUp/D2NujJQA297Wyuc8cheuIf/
	AC34PgCwU5+ORYn0gUnpxnbJib3FxCXNoWeqx58M3VWaF3EY4/nvBlZCBovRF/3wc8Du0iLF7k1
	dWDhITtZWUidEf8kUB/GS2jAO5ZDKfvgaYeaKVnu/YkkN68ggRkmDMunEjUIFMIh0OPRoT5Y5mg
	xjbA+uOmxck1G5bQTrZTwocsTCTTlwzcyh+QbTPHsQUf19LCdtYmEV/foSv4sV6+pHBL2Bmawxi
	9uFB+gGppT3WMKTmV44GXs57HK9AZKRuOcsWkTp16Tj6JpQQ2OAQxpaqxeG2IqcB5fv2qFoRkBX
	9EebVJgaPXGM0T/UG5M6pm8BJXJk1PiAvhIRslYUA3KEhM0omB+W5iWYKrhiKFWBbvf+lIJTaZT
	I=
X-Received: by 2002:a17:90b:57c5:b0:3bc:4d11:5def with SMTP id 98e67ed59e1d1-3bc4d116f89mr7608554a91.40.1798561999885;
        Tue, 29 Dec 2026 08:33:19 -0800 (PST)
Received: from fedora (n49-177-87-40.rdl1.qld.optusnet.com.au. [49.177.87.40])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm5184322a91.7.2026.12.29.08.33.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:33:19 -0800 (PST)
From: Ronnie Sahlberg <ronniesahlberg@gmail.com>
To: linux-nfs@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	selinux@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 10/14] SUNRPC: Assert the LSM label of the caller with RPCSEC_GSSv3
Date: Wed, 30 Dec 2026 02:32:18 +1000
Message-ID: <20261229163222.2650404-11-ronniesahlberg@gmail.com>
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

Add the client side of RPCSEC_GSSv3 label assertions (RFC 7861), so that
a server can apply its MAC policy to the process making a request.

The creds of an auth with a gss3_label mode stand for an LSM subject as
well as a uid. A work item sets up such a cred: rpc.gssd establishes a
version 3 context, and an RPCSEC_GSS_CREATE on it returns a child handle
that asserts the label. With RPC_GSS3_LABEL_HOST, the CREATE is made on
the host's context with the user's as the inner one (multi-principal
authentication). rpc.gssd needs support for version 3 contexts.

- Tasks give up their transport slot while they wait for a set-up.
  Otherwise, tasks holding every slot would wait for a CREATE that cannot
  get one.

- gss_destroy() cancels set-ups and waits for them before it frees the
  upcall pipes.

- Set-ups run on a WQ_MEM_RECLAIM workqueue with GFP_NOFS, as writeback
  can wait for them.

- If the server does not answer the CREATE, hard tasks retry and soft
  tasks fail. If it refuses the label, calls fail with -EACCES rather
  than go out without it.

- rpc_switch_client_transport() keeps the mode, so that labels survive
  an NFSv4 migration.

RPC_GSS3_LABEL_USER needs krb5i or krb5p, and RPC_GSS3_LABEL_HOST needs
krb5p, so that the inner context's handle is not sent in the clear.

Cached pages are only protected by the server's OPEN and ACCESS
decisions.

Signed-off-by: Ronnie Sahlberg <ronniesahlberg@gmail.com>
---
 include/linux/sunrpc/auth.h     |  11 +
 include/linux/sunrpc/auth_gss.h |  14 +
 include/linux/sunrpc/sched.h    |   1 +
 net/sunrpc/auth.c               |  35 ++
 net/sunrpc/auth_gss/auth_gss.c  | 888 +++++++++++++++++++++++++++++++-
 net/sunrpc/clnt.c               |  74 ++-
 net/sunrpc/sched.c              |   4 +
 7 files changed, 985 insertions(+), 42 deletions(-)

diff --git a/include/linux/sunrpc/auth.h b/include/linux/sunrpc/auth.h
index 61e58327b1aa..2d0313d92325 100644
--- a/include/linux/sunrpc/auth.h
+++ b/include/linux/sunrpc/auth.h
@@ -65,6 +65,13 @@ struct rpc_cred {
 
 const struct cred *rpc_machine_cred(void);
 
+/* How an RPCSEC_GSS auth asserts LSM labels with RPCSEC_GSSv3 (RFC 7861) */
+enum rpc_gss3_label {
+	RPC_GSS3_LABEL_NONE = 0,
+	RPC_GSS3_LABEL_USER,		/* the user's own context asserts it */
+	RPC_GSS3_LABEL_HOST,		/* the host's: multi-principal */
+};
+
 /*
  * Client authentication handle
  */
@@ -82,6 +89,7 @@ struct rpc_auth {
 						 * differ from the flavor in
 						 * au_ops->au_flavor in gss
 						 * case) */
+	enum rpc_gss3_label	au_gss3_label;	/* kept across migration */
 	refcount_t		au_count;	/* Reference counter */
 
 	struct rpc_cred_cache *	au_credcache;
@@ -95,6 +103,7 @@ struct rpc_auth {
 struct rpc_auth_create_args {
 	rpc_authflavor_t pseudoflavor;
 	const char *target_name;
+	enum rpc_gss3_label gss3_label;
 };
 
 /* Flags for rpcauth_lookupcred() */
@@ -157,6 +166,8 @@ int			rpcauth_unregister(const struct rpc_authops *);
 struct rpc_auth *	rpcauth_create(const struct rpc_auth_create_args *,
 				struct rpc_clnt *);
 void			rpcauth_release(struct rpc_auth *);
+int			rpcauth_set_gss3_label(struct rpc_clnt *clnt,
+				enum rpc_gss3_label mode);
 rpc_authflavor_t	rpcauth_get_pseudoflavor(rpc_authflavor_t,
 				struct rpcsec_gss_info *);
 int			rpcauth_get_gssinfo(rpc_authflavor_t,
diff --git a/include/linux/sunrpc/auth_gss.h b/include/linux/sunrpc/auth_gss.h
index b72318c94d26..f25b2ebd3ee5 100644
--- a/include/linux/sunrpc/auth_gss.h
+++ b/include/linux/sunrpc/auth_gss.h
@@ -15,6 +15,7 @@
 
 #include <linux/refcount.h>
 #include <linux/sunrpc/auth.h>
+#include <linux/security.h>
 #include <linux/sunrpc/svc.h>
 #include <linux/sunrpc/gss_api.h>
 
@@ -87,9 +88,13 @@ struct gss_cl_ctx {
 	u32			gc_win;
 	unsigned long		gc_expiry;
 	struct rcu_head		gc_rcu;
+	u32			gc_v;		/* RPCSEC_GSS version */
+	struct gss_cl_ctx	*gc_parent;	/* of a child: owns gc_gss_ctx */
 };
 
 struct gss_upcall_msg;
+struct gss3_setup;
+struct gss3_create;
 struct gss_cred {
 	struct rpc_cred		gc_base;
 	enum rpc_gss_svc	gc_service;
@@ -97,6 +102,15 @@ struct gss_cred {
 	struct gss_upcall_msg	*gc_upcall;
 	const char		*gc_principal;
 	unsigned long		gc_upcall_timestamp;
+
+	/* RPCSEC_GSSv3 label assertions, where gc_ctx is a child handle: */
+	struct lsm_prop		gc_lsmprop;	/* the subject it stands for */
+	char			*gc_label;	/* the label it asserts */
+	u32			gc_label_len;
+	struct gss_cl_ctx	*gc_owned[2];	/* contexts gc_ctx was made on */
+	struct gss3_setup	*gc_setup;
+	/* Set in the copy of a cred that makes an RPCSEC_GSS_CREATE */
+	struct gss3_create	*gc_create;
 };
 
 #endif /* _LINUX_SUNRPC_AUTH_GSS_H */
diff --git a/include/linux/sunrpc/sched.h b/include/linux/sunrpc/sched.h
index dbaad8b5f181..b5fa55321d4a 100644
--- a/include/linux/sunrpc/sched.h
+++ b/include/linux/sunrpc/sched.h
@@ -82,6 +82,7 @@ struct rpc_task {
 	struct rpc_clnt *	tk_client;	/* RPC client */
 	struct rpc_xprt *	tk_xprt;	/* Transport */
 	struct rpc_cred *	tk_op_cred;	/* cred being operated on */
+	struct rpc_cred		*tk_wait_cred;	/* cred it waited for */
 
 	struct rpc_rqst *	tk_rqstp;	/* RPC request */
 
diff --git a/net/sunrpc/auth.c b/net/sunrpc/auth.c
index 68c0595ea2fd..00b771536e94 100644
--- a/net/sunrpc/auth.c
+++ b/net/sunrpc/auth.c
@@ -243,6 +243,31 @@ rpcauth_create(const struct rpc_auth_create_args *args, struct rpc_clnt *clnt)
 }
 EXPORT_SYMBOL_GPL(rpcauth_create);
 
+/**
+ * rpcauth_set_gss3_label - Assert callers' LSM labels with RPCSEC_GSSv3
+ * @clnt: RPC client that uses an RPCSEC_GSS flavor
+ * @mode: how the labels are asserted
+ *
+ * Replaces @clnt's auth with one of the same flavor whose creds assert
+ * the LSM label of the subject each request is made as (RFC 7861).
+ *
+ * Return: zero, or a negative errno.
+ */
+int rpcauth_set_gss3_label(struct rpc_clnt *clnt, enum rpc_gss3_label mode)
+{
+	struct rpc_auth_create_args args = {
+		.pseudoflavor	= clnt->cl_auth->au_flavor,
+		.gss3_label	= mode,
+	};
+	struct rpc_auth *auth;
+
+	if (pseudoflavor_to_flavor(args.pseudoflavor) != RPC_AUTH_GSS)
+		return -EINVAL;
+	auth = rpcauth_create(&args, clnt);
+	return PTR_ERR_OR_ZERO(auth);
+}
+EXPORT_SYMBOL_GPL(rpcauth_set_gss3_label);
+
 void
 rpcauth_release(struct rpc_auth *auth)
 {
@@ -650,15 +675,22 @@ rpcauth_bindcred(struct rpc_task *task, const struct cred *cred, int flags)
 	struct rpc_cred *new = NULL;
 	int lookupflags = 0;
 	struct rpc_auth *auth = task->tk_client->cl_auth;
+	struct rpc_cred *wait_cred = task->tk_wait_cred;
 	struct auth_cred acred = {
 		.cred = cred,
 	};
 
 	if (flags & RPC_TASK_ASYNC)
 		lookupflags |= RPCAUTH_LOOKUP_NEW | RPCAUTH_LOOKUP_ASYNC;
+	/* Leave the set-up to crrefresh: cr_init would wait with the slot held */
+	else if (auth->au_gss3_label != RPC_GSS3_LABEL_NONE)
+		lookupflags |= RPCAUTH_LOOKUP_NEW;
 	if (task->tk_op_cred)
 		/* Task must use exactly this rpc_cred */
 		new = get_rpccred(task->tk_op_cred);
+	else if (wait_cred && wait_cred->cr_auth == auth)
+		/* Set up for this task, which gave up its slot for it */
+		new = get_rpccred(wait_cred);
 	else if (cred != NULL && cred != &machine_cred)
 		new = auth->au_ops->lookup_cred(auth, &acred, lookupflags);
 	else if (cred == &machine_cred)
@@ -673,6 +705,9 @@ rpcauth_bindcred(struct rpc_task *task, const struct cred *cred, int flags)
 		new = authnull_ops.lookup_cred(NULL, NULL, 0);
 	else
 		new = rpcauth_bind_new_cred(task, lookupflags);
+	/* Only once: a retry or a restart looks its cred up again */
+	task->tk_wait_cred = NULL;
+	put_rpccred(wait_cred);
 	if (IS_ERR(new))
 		return PTR_ERR(new);
 	put_rpccred(req->rq_cred);
diff --git a/net/sunrpc/auth_gss/auth_gss.c b/net/sunrpc/auth_gss/auth_gss.c
index 8ddc65e894da..58ae175f1f0a 100644
--- a/net/sunrpc/auth_gss/auth_gss.c
+++ b/net/sunrpc/auth_gss/auth_gss.c
@@ -12,6 +12,7 @@
  */
 
 #include <linux/module.h>
+#include <linux/sched/mm.h>
 #include <linux/init.h>
 #include <linux/types.h>
 #include <linux/slab.h>
@@ -100,6 +101,13 @@ struct gss_auth {
 	 */
 	struct gss_pipe *gss_pipe[2];
 	const char *target_name;
+	enum rpc_gss3_label gss3_label;
+	/* RPCSEC_GSSv3 cred set-ups running, which gss_destroy() waits for */
+	spinlock_t gss3_lock;
+	unsigned int gss3_setups;
+	struct list_head gss3_running;
+	bool gss3_dying;
+	wait_queue_head_t gss3_wait;
 };
 
 /* pipe_version >= 0 if and only if someone has a pipe open. */
@@ -107,6 +115,7 @@ static DEFINE_SPINLOCK(pipe_version_lock);
 static struct rpc_wait_queue pipe_version_rpc_waitqueue;
 static DECLARE_WAIT_QUEUE_HEAD(pipe_version_waitqueue);
 static void gss_put_auth(struct gss_auth *gss_auth);
+static void gss3_stop_setups(struct gss_auth *gss_auth);
 
 static void gss_free_ctx(struct gss_cl_ctx *);
 static const struct rpc_pipe_ops gss_upcall_ops_v0;
@@ -167,6 +176,7 @@ gss_alloc_context(void)
 	ctx = kzalloc_obj(*ctx);
 	if (ctx != NULL) {
 		ctx->gc_proc = RPC_GSS_PROC_DATA;
+		ctx->gc_v = RPC_GSS_VERSION;
 		ctx->gc_seq = 1;	/* NetApp 6.4R1 doesn't accept seq. no. 0 */
 		spin_lock_init(&ctx->gc_seq_lock);
 		refcount_set(&ctx->count,1);
@@ -244,6 +254,17 @@ gss_fill_context(const void *p, const void *end, struct gss_cl_ctx *ctx, struct
 	p = simple_get_netobj(q, end, &ctx->gc_acceptor);
 	if (IS_ERR(p))
 		goto err;
+
+	/* RFC 7861, 2.2: only usable with the version gssd set it up with */
+	if (p != end) {
+		u32 vers;
+
+		p = simple_get_bytes(p, end, &vers, sizeof(vers));
+		if (IS_ERR(p))
+			goto err;
+		if (vers == RPC_GSS_VERSION_3)
+			ctx->gc_v = vers;
+	}
 done:
 	trace_rpcgss_context(window_size, ctx->gc_expiry, now, timeout,
 			     ctx->gc_acceptor.len, ctx->gc_acceptor.data);
@@ -269,6 +290,7 @@ struct gss_upcall_msg {
 	struct rpc_wait_queue rpc_waitqueue;
 	wait_queue_head_t waitqueue;
 	struct gss_cl_ctx *ctx;
+	bool private;		/* not shared with other upcalls */
 	char databuf[UPCALL_BUF_LEN];
 };
 
@@ -320,6 +342,8 @@ __gss_find_upcall(struct rpc_pipe *pipe, kuid_t uid, const struct gss_auth *auth
 	list_for_each_entry(pos, &pipe->in_downcall, list) {
 		if (!uid_eq(pos->uid, uid))
 			continue;
+		if (pos->private)
+			continue;
 		if (pos->auth->service != auth->service)
 			continue;
 		refcount_inc(&pos->count);
@@ -339,7 +363,9 @@ gss_add_msg(struct gss_upcall_msg *gss_msg)
 	struct gss_upcall_msg *old;
 
 	spin_lock(&pipe->lock);
-	old = __gss_find_upcall(pipe, gss_msg->uid, gss_msg->auth);
+	old = NULL;
+	if (!gss_msg->private)
+		old = __gss_find_upcall(pipe, gss_msg->uid, gss_msg->auth);
 	if (old == NULL) {
 		refcount_inc(&gss_msg->count);
 		list_add(&gss_msg->list, &pipe->in_downcall);
@@ -490,6 +516,15 @@ static int gss_encode_v1_msg(struct gss_upcall_msg *gss_msg,
 		p += len;
 		gss_msg->msg.len += len;
 	}
+
+	/* For label assertions, the context has to be a version 3 one */
+	if (gss_msg->auth->gss3_label != RPC_GSS3_LABEL_NONE) {
+		len = scnprintf(p, buflen, " rpcsec_gss_version=%d",
+				RPC_GSS_VERSION_3);
+		buflen -= len;
+		p += len;
+		gss_msg->msg.len += len;
+	}
 	trace_rpcgss_upcall_msg(gss_msg->databuf);
 	len = scnprintf(p, buflen, "\n");
 	if (len == 0)
@@ -562,16 +597,15 @@ gss_alloc_msg(struct gss_auth *gss_auth,
 }
 
 static struct gss_upcall_msg *
-gss_setup_upcall(struct gss_auth *gss_auth, struct rpc_cred *cred)
+__gss_setup_upcall(struct gss_auth *gss_auth, kuid_t uid,
+		   const char *service_name, bool private)
 {
-	struct gss_cred *gss_cred = container_of(cred,
-			struct gss_cred, gc_base);
 	struct gss_upcall_msg *gss_new, *gss_msg;
-	kuid_t uid = cred->cr_cred->fsuid;
 
-	gss_new = gss_alloc_msg(gss_auth, uid, gss_cred->gc_principal);
+	gss_new = gss_alloc_msg(gss_auth, uid, service_name);
 	if (IS_ERR(gss_new))
 		return gss_new;
+	gss_new->private = private;
 	gss_msg = gss_add_msg(gss_new);
 	if (gss_msg == gss_new) {
 		int res;
@@ -588,6 +622,16 @@ gss_setup_upcall(struct gss_auth *gss_auth, struct rpc_cred *cred)
 	return gss_msg;
 }
 
+static struct gss_upcall_msg *
+gss_setup_upcall(struct gss_auth *gss_auth, struct rpc_cred *cred)
+{
+	struct gss_cred *gss_cred = container_of(cred,
+			struct gss_cred, gc_base);
+
+	return __gss_setup_upcall(gss_auth, cred->cr_cred->fsuid,
+				  gss_cred->gc_principal, false);
+}
+
 static void warn_gssd(void)
 {
 	dprintk("AUTH_GSS upcall failed. Please check user daemon is running.\n");
@@ -1048,6 +1092,18 @@ gss_create_new(const struct rpc_auth_create_args *args, struct rpc_clnt *clnt)
 	gss_auth->service = gss_pseudoflavor_to_service(gss_auth->mech, flavor);
 	if (gss_auth->service == 0)
 		goto err_put_mech;
+	/* RFC 7861, 2.7: a CREATE needs integrity, a multi-principal one privacy */
+	gss_auth->gss3_label = args->gss3_label;
+	if (gss_auth->gss3_label == RPC_GSS3_LABEL_HOST &&
+	    gss_auth->service != RPC_GSS_SVC_PRIVACY) {
+		pr_warn_ratelimited("RPC: RPCSEC_GSSv3 labels asserted by the host need privacy (krb5p)\n");
+		goto err_put_mech;
+	}
+	if (gss_auth->gss3_label == RPC_GSS3_LABEL_USER &&
+	    gss_auth->service == RPC_GSS_SVC_NONE) {
+		pr_warn_ratelimited("RPC: RPCSEC_GSSv3 labels need integrity or privacy (krb5i or krb5p)\n");
+		goto err_put_mech;
+	}
 	if (!gssd_running(gss_auth->net))
 		goto err_put_mech;
 	auth = &gss_auth->rpc_auth;
@@ -1061,8 +1117,14 @@ gss_create_new(const struct rpc_auth_create_args *args, struct rpc_clnt *clnt)
 	auth->au_flavor = flavor;
 	if (gss_pseudoflavor_to_datatouch(gss_auth->mech, flavor))
 		__set_bit(RPCAUTH_AUTH_DATATOUCH, &auth->au_flags);
+	auth->au_gss3_label = gss_auth->gss3_label;
 	refcount_set(&auth->au_count, 1);
 	kref_init(&gss_auth->kref);
+	spin_lock_init(&gss_auth->gss3_lock);
+	gss_auth->gss3_setups = 0;
+	INIT_LIST_HEAD(&gss_auth->gss3_running);
+	gss_auth->gss3_dying = false;
+	init_waitqueue_head(&gss_auth->gss3_wait);
 
 	err = rpcauth_init_credcache(auth);
 	if (err)
@@ -1145,6 +1207,8 @@ gss_destroy(struct rpc_auth *auth)
 		spin_unlock(&gss_auth_hash_lock);
 	}
 
+	gss3_stop_setups(gss_auth);
+
 	gss_pipe_free(gss_auth->gss_pipe[0]);
 	gss_auth->gss_pipe[0] = NULL;
 	gss_pipe_free(gss_auth->gss_pipe[1]);
@@ -1180,6 +1244,8 @@ gss_auth_find_or_add_hashed(const struct rpc_auth_create_args *args,
 			continue;
 		if (gss_auth->rpc_auth.au_flavor != args->pseudoflavor)
 			continue;
+		if (gss_auth->gss3_label != args->gss3_label)
+			continue;
 		if (gss_auth->target_name != args->target_name) {
 			if (gss_auth->target_name == NULL)
 				continue;
@@ -1241,7 +1307,8 @@ gss_create(const struct rpc_auth_create_args *args, struct rpc_clnt *clnt)
 }
 
 static struct gss_cred *
-gss_dup_cred(struct gss_auth *gss_auth, struct gss_cred *gss_cred)
+gss_dup_cred(struct gss_auth *gss_auth, struct gss_cred *gss_cred,
+	     struct gss_cl_ctx *ctx)
 {
 	struct gss_cred *new;
 
@@ -1251,8 +1318,6 @@ gss_dup_cred(struct gss_auth *gss_auth, struct gss_cred *gss_cred)
 		struct auth_cred acred = {
 			.cred = gss_cred->gc_base.cr_cred,
 		};
-		struct gss_cl_ctx *ctx =
-			rcu_dereference_protected(gss_cred->gc_ctx, 1);
 
 		rpcauth_init_cred(&new->gc_base, &acred,
 				&gss_auth->rpc_auth,
@@ -1274,15 +1339,13 @@ gss_dup_cred(struct gss_auth *gss_auth, struct gss_cred *gss_cred)
  * all RPCSEC_GSS state associated with that context.
  */
 static void
-gss_send_destroy_context(struct rpc_cred *cred)
+__gss_send_destroy_context(struct gss_auth *gss_auth, struct gss_cred *gss_cred,
+			   struct gss_cl_ctx *ctx)
 {
-	struct gss_cred *gss_cred = container_of(cred, struct gss_cred, gc_base);
-	struct gss_auth *gss_auth = container_of(cred->cr_auth, struct gss_auth, rpc_auth);
-	struct gss_cl_ctx *ctx = rcu_dereference_protected(gss_cred->gc_ctx, 1);
 	struct gss_cred *new;
 	struct rpc_task *task;
 
-	new = gss_dup_cred(gss_auth, gss_cred);
+	new = gss_dup_cred(gss_auth, gss_cred, ctx);
 	if (new) {
 		ctx->gc_proc = RPC_GSS_PROC_DESTROY;
 
@@ -1296,13 +1359,736 @@ gss_send_destroy_context(struct rpc_cred *cred)
 	}
 }
 
+static void
+gss_send_destroy_context(struct rpc_cred *cred)
+{
+	struct gss_cred *gss_cred = container_of(cred, struct gss_cred, gc_base);
+	struct gss_auth *gss_auth = container_of(cred->cr_auth, struct gss_auth, rpc_auth);
+
+	__gss_send_destroy_context(gss_auth, gss_cred,
+				   rcu_dereference_protected(gss_cred->gc_ctx, 1));
+}
+
+/*
+ * RFC 7861, Section 2.3: the verifiers of Replies to RPCSEC_GSSv3 Calls,
+ * and the MIC a multi-principal CREATE's Reply carries, are MICs over
+ * the Call's header, from the XID through the credential, with the
+ * message type changed to REPLY. A retransmitted Call may have been
+ * sent with another sequence number in its credential: try each one
+ * the request was sent with, as gss_validate() does for version 1.
+ */
+#define GSS3_CRED_SEQ_WORD	10	/* XID .. cr_len, gc_v, gc_proc */
+
+static u32 gss3_verify_hdr_mic(struct gss_ctx *gctx, struct rpc_rqst *req,
+			       void *mic, u32 len)
+{
+	const struct kvec *head = &req->rq_snd_buf.head[0];
+	struct xdr_netobj token = { .len = len, .data = mic };
+	struct xdr_buf buf;
+	struct kvec iov;
+	u32 maj_stat = GSS_S_BAD_SIG;
+	__be32 *hdr;
+	size_t hdr_len;
+	int i;
+
+	if (head->iov_len < 8 * XDR_UNIT)
+		return GSS_S_DEFECTIVE_TOKEN;
+	hdr_len = be32_to_cpup((__be32 *)head->iov_base + 7);
+	if (hdr_len > RPC_MAX_AUTH_SIZE)
+		return GSS_S_DEFECTIVE_TOKEN;
+	hdr_len += 8 * XDR_UNIT;
+	if (hdr_len > head->iov_len ||
+	    hdr_len < (GSS3_CRED_SEQ_WORD + 1) * XDR_UNIT)
+		return GSS_S_DEFECTIVE_TOKEN;
+
+	hdr = kmemdup(head->iov_base, hdr_len, GFP_KERNEL);
+	if (!hdr)
+		return GSS_S_FAILURE;
+	hdr[1] = rpc_reply;
+	iov.iov_base = hdr;
+	iov.iov_len = hdr_len;
+	xdr_buf_from_iov(&iov, &buf);
+	for (i = 0; i < req->rq_seqno_count; i++) {
+		hdr[GSS3_CRED_SEQ_WORD] = cpu_to_be32(req->rq_seqnos[i]);
+		maj_stat = gss_verify_mic(gctx, &buf, &token);
+		if (maj_stat != GSS_S_BAD_SIG)
+			break;
+	}
+	kfree(hdr);
+	return maj_stat;
+}
+
+/*
+ * RPCSEC_GSSv3 label assertions (RFC 7861)
+ *
+ * With a gss3_label mode, a cred also stands for the LSM subject of the
+ * creds it is looked up for, and asserts that subject's label: gssd sets
+ * up a version 3 context for its user and, with RPC_GSS3_LABEL_HOST, one
+ * for the host's machine credential, and an RPCSEC_GSS_CREATE made on one
+ * of them returns a child handle that carries the label. The child is
+ * the cred's context. The contexts it was created on are the cred's own:
+ * their upcalls are not shared, and destroying them destroys the child.
+ *
+ * Setting a cred up takes upcalls and an RPC, so a work item does it,
+ * and the process or task that needs the cred waits for it.
+ */
+
+#define GSS3_MAX_LABEL_LEN	2048	/* the bound NFSv4.2 puts on sec_label */
+#define GSS3_MIC_LEN		(GSS_KRB5_TOK_HDR_LEN + GSS_KRB5_MAX_CKSUM_LEN)
+#define GSS3_LFS_LINUX		0	/* the LSM's own context string */
+
+struct gss3_setup {
+	struct work_struct	work;
+	struct gss_cred		*cred;
+	spinlock_t		lock;
+	bool			running;
+	unsigned int		gen;		/* runs done */
+	int			status;		/* of the last run */
+	struct list_head	list;		/* on the auth's gss3_running */
+	struct rpc_task		*create;	/* CREATE in flight, under gss3_lock */
+	struct rpc_wait_queue	rpc_waitqueue;	/* tasks waiting */
+	wait_queue_head_t	waitqueue;	/* processes waiting */
+};
+
+struct gss3_create {
+	struct gss_cred		*cred;		/* the cred being set up */
+	struct gss_cl_ctx	*inner;		/* multi-principal: the user's */
+	u8			mic[GSS3_MIC_LEN]; /* the inner context's MIC */
+	u32			mic_len;
+	struct xdr_netobj	handle;		/* the child's */
+};
+
+/* Writeback waits for the set-ups */
+static struct workqueue_struct *gss3_wq;
+static void gss3_setup_work(struct work_struct *work);
+
+/*
+ * The label a cred asserts: its LSM subject's context string, without
+ * the NUL that SELinux counts in its length. With no LSM subject there
+ * is no label to assert, and the child carries none.
+ */
+static int gss3_init_cred(struct gss_cred *gss_cred, const struct cred *cred,
+			  gfp_t gfp)
+{
+	struct lsm_context ctx = { };
+	struct gss3_setup *setup;
+	int len, err = 0;
+
+	security_cred_getlsmprop(cred, &gss_cred->gc_lsmprop);
+	if (lsmprop_is_set(&gss_cred->gc_lsmprop)) {
+		len = security_lsmprop_to_secctx(&gss_cred->gc_lsmprop, &ctx,
+						 LSM_ID_UNDEF);
+		if (len < 0)
+			return len;
+		if (len > 0 && ctx.context) {
+			len = strnlen(ctx.context, len);
+			if (len && len <= GSS3_MAX_LABEL_LEN) {
+				gss_cred->gc_label = kmemdup(ctx.context, len,
+							     gfp);
+				gss_cred->gc_label_len = len;
+				if (!gss_cred->gc_label)
+					err = -ENOMEM;
+			} else {
+				err = -EINVAL;
+			}
+		}
+		security_release_secctx(&ctx);
+		if (err)
+			return err;
+	}
+
+	setup = kzalloc_obj(*setup, gfp);
+	if (!setup)
+		return -ENOMEM;
+	INIT_WORK(&setup->work, gss3_setup_work);
+	setup->cred = gss_cred;
+	spin_lock_init(&setup->lock);
+	rpc_init_wait_queue(&setup->rpc_waitqueue, "RPCSEC_GSSv3 create");
+	init_waitqueue_head(&setup->waitqueue);
+	gss_cred->gc_setup = setup;
+	return 0;
+}
+
+static void gss3_free_cred(struct gss_cred *gss_cred)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(gss_cred->gc_owned); i++)
+		if (gss_cred->gc_owned[i])
+			gss_put_ctx(gss_cred->gc_owned[i]);
+	if (gss_cred->gc_setup) {
+		rpc_destroy_wait_queue(&gss_cred->gc_setup->rpc_waitqueue);
+		kfree(gss_cred->gc_setup);
+	}
+}
+
+/* Does the labelled @gss_cred stand for the LSM subject of @cred? */
+static bool gss3_match_subject(const struct gss_cred *gss_cred,
+			       const struct cred *cred)
+{
+	struct lsm_prop prop = { };
+
+	security_cred_getlsmprop(cred, &prop);
+	return !memcmp(&prop, &gss_cred->gc_lsmprop, sizeof(prop));
+}
+
+static void gss3_destroy_ctx(struct gss_auth *gss_auth,
+			     struct gss_cred *gss_cred, struct gss_cl_ctx *ctx)
+{
+	if (ctx) {
+		__gss_send_destroy_context(gss_auth, gss_cred, ctx);
+		gss_put_ctx(ctx);
+	}
+}
+
+static void gss3_send_destroy(struct gss_cred *gss_cred)
+{
+	struct gss_auth *gss_auth = container_of(gss_cred->gc_base.cr_auth,
+						 struct gss_auth, rpc_auth);
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(gss_cred->gc_owned); i++) {
+		gss3_destroy_ctx(gss_auth, gss_cred, gss_cred->gc_owned[i]);
+		gss_cred->gc_owned[i] = NULL;
+	}
+}
+
+/*
+ * Whether a set-up should stop waiting: its auth is being destroyed,
+ * or its RPC client was shut down. If that is the client whose release
+ * destroys the auth, the set-up's reference on it keeps gss_destroy()
+ * from running, and nothing wakes the set-up: gss3_upcall() checks this
+ * at least once a second.
+ */
+static bool gss3_give_up(struct gss_auth *gss_auth)
+{
+	return READ_ONCE(gss_auth->gss3_dying) || gss_auth->client->cl_shutdown;
+}
+
+/*
+ * An upcall of the cred's own, so that its context is not handed to
+ * another cred for the same uid as well.
+ */
+static int gss3_upcall(struct gss_auth *gss_auth, kuid_t uid,
+		       const char *service_name, struct gss_cl_ctx **ctxp)
+{
+	struct sunrpc_net *sn = net_generic(gss_auth->net, sunrpc_net_id);
+	struct gss_upcall_msg *gss_msg;
+	struct rpc_pipe *pipe;
+	DEFINE_WAIT(wait);
+	int err;
+
+retry:
+	if (!gssd_running(gss_auth->net)) {
+		warn_gssd();
+		return -EACCES;
+	}
+	gss_msg = __gss_setup_upcall(gss_auth, uid, service_name, true);
+	if (PTR_ERR(gss_msg) == -EAGAIN) {
+		err = wait_event_interruptible_timeout(pipe_version_waitqueue,
+				sn->pipe_version >= 0 ||
+				READ_ONCE(gss_auth->gss3_dying), 15 * HZ);
+		if (gss3_give_up(gss_auth))
+			return -EIO;
+		if (sn->pipe_version < 0) {
+			warn_gssd();
+			return -EACCES;
+		}
+		if (err < 0)
+			return err;
+		goto retry;
+	}
+	if (IS_ERR(gss_msg))
+		return PTR_ERR(gss_msg);
+
+	/* gss3_dying is set before the wakeup; a shut-down client is polled for */
+	pipe = gss_msg->pipe;
+	for (;;) {
+		prepare_to_wait(&gss_msg->waitqueue, &wait, TASK_IDLE);
+		spin_lock(&pipe->lock);
+		if (gss_msg->ctx != NULL || gss_msg->msg.errno < 0 ||
+		    gss3_give_up(gss_auth))
+			break;
+		spin_unlock(&pipe->lock);
+		schedule_timeout(HZ);
+	}
+	err = gss_msg->msg.errno < 0 ? gss_msg->msg.errno : -EIO;
+	if (gss_msg->ctx) {
+		*ctxp = gss_get_ctx(gss_msg->ctx);
+		err = 0;
+	}
+	spin_unlock(&pipe->lock);
+	finish_wait(&gss_msg->waitqueue, &wait);
+	gss_release_msg(gss_msg);
+	return err;
+}
+
+/*
+ * A version 3 context for @uid. An upcall made at the same time for the
+ * same uid by an auth without label assertions can be answered with
+ * this one's version 1 context, so a version 1 context is retried once.
+ */
+static int gss3_get_ctx(struct gss_auth *gss_auth, kuid_t uid,
+			const char *service_name, struct gss_cl_ctx **ctxp)
+{
+	struct gss_cl_ctx *ctx;
+	int tries, err;
+
+	for (tries = 0; tries < 2; tries++) {
+		err = gss3_upcall(gss_auth, uid, service_name, &ctx);
+		if (err)
+			return err;
+		if (ctx->gc_v == RPC_GSS_VERSION_3) {
+			*ctxp = ctx;
+			return 0;
+		}
+		gss_put_ctx(ctx);
+	}
+	pr_warn_ratelimited("RPC: gssd set up an RPCSEC_GSS version 1 context: asserting labels needs an rpc.gssd that sets up version 3 ones\n");
+	return -EACCES;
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
+ *	struct rgss3_gss_mp_auth {
+ *		opaque               rgmp_handle<>;
+ *		opaque               rgmp_rpcheader_mic<>;
+ *	};
+ *
+ *	struct rgss3_label {
+ *		rgss3_lfs            rl_lfs;
+ *		opaque               rl_label<>;
+ *	};
+ */
+static void gss3_enc_create(struct rpc_rqst *req, struct xdr_stream *xdr,
+			    const void *data)
+{
+	const struct gss3_create *create = data;
+	const struct gss_cred *gss_cred = create->cred;
+
+	if (create->inner) {
+		xdr_stream_encode_bool(xdr, true);
+		xdr_stream_encode_opaque(xdr, create->inner->gc_wire_ctx.data,
+					 create->inner->gc_wire_ctx.len);
+		xdr_stream_encode_opaque(xdr, create->mic, create->mic_len);
+	} else {
+		xdr_stream_encode_bool(xdr, false);
+	}
+	xdr_stream_encode_bool(xdr, false);		/* rca_chan_bind_mic */
+	if (!gss_cred->gc_label) {
+		xdr_stream_encode_u32(xdr, 0);		/* rca_assertions */
+		return;
+	}
+	xdr_stream_encode_u32(xdr, 1);
+	xdr_stream_encode_u32(xdr, RGSS3_ASSERTION_LABEL);
+	xdr_stream_encode_u32(xdr, GSS3_LFS_LINUX);	/* rlf_lfs */
+	xdr_stream_encode_u32(xdr, 0);			/* rlf_pi */
+	xdr_stream_encode_opaque(xdr, gss_cred->gc_label,
+				 gss_cred->gc_label_len);
+}
+
+/*
+ * The Reply's rgmp_rpcheader_mic is the inner context's MIC over the
+ * Call header with the message type changed to REPLY (Section 2.7.1.1).
+ */
+static bool gss3_verify_reply_mic(struct rpc_rqst *req,
+				  const struct gss3_create *create,
+				  void *mic, u32 len)
+{
+	return gss3_verify_hdr_mic(create->inner->gc_gss_ctx, req,
+				   mic, len) == GSS_S_COMPLETE;
+}
+
+/*
+ *	struct rgss3_create_res {
+ *		opaque               rcr_handle<>;
+ *		rgss3_gss_mp_auth    *rcr_mp_auth;
+ *		rgss3_chan_binding   *rcr_chan_bind_mic;
+ *		rgss3_assertion_u    rcr_assertions<>;
+ *	};
+ *
+ * The server lists the assertions it accepted. A label it does not
+ * accept it refuses with RPCSEC_GSS_LABEL_PROBLEM, but check that it
+ * is listed all the same, so that a child without it is never used.
+ */
+static int gss3_dec_create(struct rpc_rqst *req, struct xdr_stream *xdr,
+			   void *data)
+{
+	struct gss3_create *create = data;
+	const struct gss_cred *gss_cred = create->cred;
+	bool label_ok = !gss_cred->gc_label;
+	u32 present, count, type, lfs, pi, i;
+	ssize_t len;
+	void *ptr;
+
+	len = xdr_stream_decode_opaque_inline(xdr, &ptr, RPC_MAX_AUTH_SIZE);
+	if (len <= 0)
+		return -EIO;
+	create->handle.data = kmemdup(ptr, len, GFP_KERNEL);
+	if (!create->handle.data)
+		return -ENOMEM;
+	create->handle.len = len;
+
+	if (xdr_stream_decode_bool(xdr, &present) < 0)
+		return -EIO;
+	if (present != !!create->inner)
+		return -EACCES;
+	if (present) {
+		len = xdr_stream_decode_opaque_inline(xdr, &ptr,
+						      RPC_MAX_AUTH_SIZE);
+		if (len < 0)
+			return -EIO;
+		if (len != create->inner->gc_wire_ctx.len ||
+		    memcmp(ptr, create->inner->gc_wire_ctx.data, len))
+			return -EACCES;
+		len = xdr_stream_decode_opaque_inline(xdr, &ptr,
+						      RPC_MAX_AUTH_SIZE);
+		if (len < 0)
+			return -EIO;
+		if (!gss3_verify_reply_mic(req, create, ptr, len))
+			return -EACCES;
+	}
+
+	if (xdr_stream_decode_bool(xdr, &present) < 0)	/* rcr_chan_bind_mic */
+		return -EIO;
+	if (present &&
+	    xdr_stream_decode_opaque_inline(xdr, &ptr, RPC_MAX_AUTH_SIZE) < 0)
+		return -EIO;
+
+	if (xdr_stream_decode_u32(xdr, &count) < 0)
+		return -EIO;
+	for (i = 0; i < count; i++) {
+		/* Only a label was asserted, so only a label can come back */
+		if (xdr_stream_decode_u32(xdr, &type) < 0 ||
+		    type != RGSS3_ASSERTION_LABEL)
+			return -EIO;
+		if (xdr_stream_decode_u32(xdr, &lfs) < 0 ||
+		    xdr_stream_decode_u32(xdr, &pi) < 0)
+			return -EIO;
+		len = xdr_stream_decode_opaque_inline(xdr, &ptr,
+						      GSS3_MAX_LABEL_LEN);
+		if (len < 0)
+			return -EIO;
+		if (gss_cred->gc_label && lfs == GSS3_LFS_LINUX &&
+		    len == gss_cred->gc_label_len &&
+		    !memcmp(ptr, gss_cred->gc_label, len))
+			label_ok = true;
+	}
+	return label_ok ? 0 : -EACCES;
+}
+
+#define GSS3_CREATE_ARGS_SZ	(1 + 1 + XDR_QUADLEN(RPC_MAX_AUTH_SIZE) + \
+				 1 + XDR_QUADLEN(GSS3_MIC_LEN) + 1 + 1 + \
+				 1 + 2 + 1 + XDR_QUADLEN(GSS3_MAX_LABEL_LEN))
+#define GSS3_CREATE_RES_SZ	(1 + XDR_QUADLEN(RPC_MAX_AUTH_SIZE) + \
+				 1 + 1 + XDR_QUADLEN(RPC_MAX_AUTH_SIZE) + \
+				 1 + XDR_QUADLEN(RPC_MAX_AUTH_SIZE) + \
+				 1 + XDR_QUADLEN(RPC_MAX_AUTH_SIZE) + \
+				 1 + 1 + 2 + 1 + XDR_QUADLEN(GSS3_MAX_LABEL_LEN))
+
+/* RPCSEC_GSS_CREATE is a NULL procedure call, like the other controls */
+static const struct rpc_procinfo gss3_create_procinfo = {
+	.p_proc		= 0,
+	.p_encode	= gss3_enc_create,
+	.p_decode	= gss3_dec_create,
+	.p_arglen	= GSS3_CREATE_ARGS_SZ,
+	.p_replen	= GSS3_CREATE_RES_SZ,
+	.p_name		= "RPCSEC_GSS_CREATE",
+};
+
+static const struct rpc_call_ops gss3_create_ops = {
+};
+
+/*
+ * Make an RPCSEC_GSS_CREATE on @parent, with @inner for multi-principal
+ * authentication, and return the child it creates. The child uses the
+ * parent's GSS context, as the server does.
+ */
+static int gss3_create_child(struct gss_auth *gss_auth,
+			     struct gss_cred *gss_cred,
+			     struct gss_cl_ctx *parent,
+			     struct gss_cl_ctx *inner,
+			     struct gss_cl_ctx **childp)
+{
+	struct gss3_create create = {
+		.cred	= gss_cred,
+		.inner	= inner,
+	};
+	struct rpc_message msg = {
+		.rpc_proc	= &gss3_create_procinfo,
+		.rpc_argp	= &create,
+		.rpc_resp	= &create,
+	};
+	struct rpc_task_setup task_setup = {
+		.rpc_client	= gss_auth->client,
+		.rpc_message	= &msg,
+		.callback_ops	= &gss3_create_ops,
+		.flags		= RPC_TASK_ASYNC | RPC_TASK_SOFT |
+				  RPC_TASK_TIMEOUT,
+	};
+	struct gss3_setup *setup = gss_cred->gc_setup;
+	struct gss_cl_ctx *child;
+	struct rpc_task *task;
+	struct gss_cred *new;
+	int err;
+
+	new = gss_dup_cred(gss_auth, gss_cred, parent);
+	if (!new)
+		return -ENOMEM;
+	new->gc_create = &create;
+	task_setup.rpc_op_cred = &new->gc_base;
+	task = rpc_run_task(&task_setup);
+	if (IS_ERR(task)) {
+		err = PTR_ERR(task);
+		goto out;
+	}
+	/* Asynchronous only so that gss3_stop_setups() can cancel it */
+	spin_lock(&gss_auth->gss3_lock);
+	setup->create = task;
+	if (gss_auth->gss3_dying)
+		rpc_signal_task(task);
+	spin_unlock(&gss_auth->gss3_lock);
+	rpc_wait_for_completion_task(task);
+	spin_lock(&gss_auth->gss3_lock);
+	setup->create = NULL;
+	spin_unlock(&gss_auth->gss3_lock);
+	err = task->tk_status;
+	rpc_put_task(task);
+	if (err)
+		goto out;
+
+	err = -ENOMEM;
+	child = gss_alloc_context();
+	if (!child)
+		goto out;
+	child->gc_v = RPC_GSS_VERSION_3;
+	child->gc_wire_ctx = create.handle;
+	create.handle.data = NULL;
+	child->gc_gss_ctx = parent->gc_gss_ctx;
+	child->gc_parent = gss_get_ctx(parent);
+	child->gc_win = parent->gc_win;
+	child->gc_expiry = parent->gc_expiry;
+	if (inner && time_before(inner->gc_expiry, child->gc_expiry))
+		child->gc_expiry = inner->gc_expiry;
+	if (parent->gc_acceptor.len) {
+		child->gc_acceptor.data = kmemdup(parent->gc_acceptor.data,
+						  parent->gc_acceptor.len,
+						  GFP_KERNEL);
+		if (!child->gc_acceptor.data) {
+			gss_put_ctx(child);
+			goto out;
+		}
+		child->gc_acceptor.len = parent->gc_acceptor.len;
+	}
+	*childp = child;
+	err = 0;
+out:
+	kfree(create.handle.data);
+	put_rpccred(&new->gc_base);
+	return err;
+}
+
+static void gss3_setup_work(struct work_struct *work)
+{
+	struct gss3_setup *setup = container_of(work, struct gss3_setup, work);
+	struct gss_cred *gss_cred = setup->cred;
+	struct rpc_cred *cred = &gss_cred->gc_base;
+	struct gss_auth *gss_auth = container_of(cred->cr_auth,
+						 struct gss_auth, rpc_auth);
+	struct gss_cl_ctx *user = NULL, *host = NULL, *child = NULL;
+	struct rpc_clnt *clnt = gss_auth->client;
+	unsigned int nofs = memalloc_nofs_save();
+	bool dying;
+	int err;
+
+	/* gss_destroy() waits for counted set-ups; the client must outlive the CREATE */
+	kref_get(&gss_auth->kref);
+	spin_lock(&gss_auth->gss3_lock);
+	dying = gss_auth->gss3_dying || !refcount_inc_not_zero(&clnt->cl_count);
+	if (!dying) {
+		gss_auth->gss3_setups++;
+		list_add(&setup->list, &gss_auth->gss3_running);
+	}
+	spin_unlock(&gss_auth->gss3_lock);
+	if (dying) {
+		err = -EIO;
+		goto done;
+	}
+
+	err = gss3_get_ctx(gss_auth, cred->cr_cred->fsuid, NULL, &user);
+	if (!err && gss_auth->gss3_label == RPC_GSS3_LABEL_HOST)
+		err = gss3_get_ctx(gss_auth, GLOBAL_ROOT_UID, "*", &host);
+	if (!err)
+		err = gss3_create_child(gss_auth, gss_cred, host ?: user,
+					host ? user : NULL, &child);
+	if (err) {
+		/* No ticket and cancelled by gss3_stop_setups() are not worth a message */
+		if (err != -EKEYEXPIRED && err != -ERESTARTSYS)
+			pr_info_ratelimited("RPC: RPCSEC_GSSv3 label %.*s for uid %u not asserted: %d\n",
+					    gss_cred->gc_label ?
+						gss_cred->gc_label_len : 6,
+					    gss_cred->gc_label ?: "(none)",
+					    from_kuid(&init_user_ns,
+						      cred->cr_cred->fsuid),
+					    err);
+		gss3_destroy_ctx(gss_auth, gss_cred, host);
+		gss3_destroy_ctx(gss_auth, gss_cred, user);
+	} else {
+		gss_cred->gc_owned[0] = host ?: user;
+		gss_cred->gc_owned[1] = host ? user : NULL;
+		clear_bit(RPCAUTH_CRED_NEGATIVE, &cred->cr_flags);
+		gss_cred_set_ctx(cred, child);
+		gss_put_ctx(child);
+	}
+	if (err == -EKEYEXPIRED) {
+		set_bit(RPCAUTH_CRED_NEGATIVE, &cred->cr_flags);
+		gss_cred->gc_upcall_timestamp = jiffies;
+	}
+
+	spin_lock(&gss_auth->gss3_lock);
+	list_del(&setup->list);
+	spin_unlock(&gss_auth->gss3_lock);
+done:
+	spin_lock(&setup->lock);
+	setup->status = err;
+	setup->running = false;
+	setup->gen++;
+	rpc_wake_up_status(&setup->rpc_waitqueue, err);
+	spin_unlock(&setup->lock);
+	wake_up_all(&setup->waitqueue);
+	put_rpccred(cred);
+
+	if (!dying) {
+		/* Leave the count first: dropping the last client ref waits for it */
+		spin_lock(&gss_auth->gss3_lock);
+		if (!--gss_auth->gss3_setups && gss_auth->gss3_dying)
+			wake_up_all(&gss_auth->gss3_wait);
+		spin_unlock(&gss_auth->gss3_lock);
+		rpc_release_client(clnt);
+	}
+	gss_put_auth(gss_auth);
+	memalloc_nofs_restore(nofs);
+}
+
+static bool gss3_setups_done(struct gss_auth *gss_auth)
+{
+	bool done;
+
+	spin_lock(&gss_auth->gss3_lock);
+	done = !gss_auth->gss3_setups;
+	spin_unlock(&gss_auth->gss3_lock);
+	return done;
+}
+
+/*
+ * Make the cred set-ups still running give up and wait for them, before
+ * the auth's pipes are freed. A set-up waiting for gssd is woken, and
+ * its CREATE is cancelled: gss_auth->client can be the parent of the
+ * client that is shut down, and still be in use.
+ */
+static void gss3_stop_setups(struct gss_auth *gss_auth)
+{
+	struct gss_upcall_msg *gss_msg;
+	struct gss3_setup *setup;
+	struct rpc_pipe *pipe;
+	int i;
+
+	spin_lock(&gss_auth->gss3_lock);
+	gss_auth->gss3_dying = true;
+	list_for_each_entry(setup, &gss_auth->gss3_running, list)
+		if (setup->create)
+			rpc_signal_task(setup->create);
+	spin_unlock(&gss_auth->gss3_lock);
+
+	wake_up_all(&pipe_version_waitqueue);
+	for (i = 0; i < ARRAY_SIZE(gss_auth->gss_pipe); i++) {
+		if (!gss_auth->gss_pipe[i])
+			continue;
+		pipe = gss_auth->gss_pipe[i]->pipe;
+		spin_lock(&pipe->lock);
+		list_for_each_entry(gss_msg, &pipe->in_downcall, list)
+			if (gss_msg->auth == gss_auth)
+				wake_up_all(&gss_msg->waitqueue);
+		spin_unlock(&pipe->lock);
+	}
+	wait_event(gss_auth->gss3_wait, gss3_setups_done(gss_auth));
+}
+
+/* Called with setup->lock held */
+static unsigned int gss3_start_setup(struct gss3_setup *setup)
+{
+	if (!setup->running) {
+		setup->running = true;
+		get_rpccred(&setup->cred->gc_base);
+		queue_work(gss3_wq, &setup->work);
+	}
+	return setup->gen;
+}
+
+/* For a process: wait for the cred to be set up */
+static int gss3_cred_init(struct gss_cred *gss_cred)
+{
+	struct gss3_setup *setup = gss_cred->gc_setup;
+	unsigned int gen;
+	int err;
+
+	spin_lock(&setup->lock);
+	/* Set up since the caller looked: another run would leak its contexts */
+	if (!test_bit(RPCAUTH_CRED_NEW, &gss_cred->gc_base.cr_flags)) {
+		spin_unlock(&setup->lock);
+		return 0;
+	}
+	gen = gss3_start_setup(setup);
+	spin_unlock(&setup->lock);
+	err = wait_event_killable(setup->waitqueue,
+				  READ_ONCE(setup->gen) != gen);
+	if (err)
+		return err;
+	spin_lock(&setup->lock);
+	err = setup->status;
+	spin_unlock(&setup->lock);
+	return err;
+}
+
+/*
+ * For a task: sleep until the cred is set up, with the outcome as
+ * status. The set-up sends a CREATE of its own on the same transport,
+ * so return 1 to have the task give back its slot while it sleeps.
+ */
+static int gss3_refresh(struct rpc_task *task)
+{
+	struct rpc_cred *cred = task->tk_rqstp->rq_cred;
+	struct gss3_setup *setup =
+		container_of(cred, struct gss_cred, gc_base)->gc_setup;
+	int ret = 0;
+
+	spin_lock(&setup->lock);
+	if (test_bit(RPCAUTH_CRED_NEW, &cred->cr_flags)) {
+		gss3_start_setup(setup);
+		rpc_sleep_on(&setup->rpc_waitqueue, task, NULL);
+		ret = 1;
+	}
+	spin_unlock(&setup->lock);
+	return ret;
+}
+
 /* gss_destroy_cred (and gss_free_ctx) are used to clean up after failure
  * to create a new cred or context, so they check that things have been
  * allocated before freeing them. */
 static void
 gss_do_free_ctx(struct gss_cl_ctx *ctx)
 {
-	gss_delete_sec_context(&ctx->gc_gss_ctx);
+	if (ctx->gc_parent)
+		gss_put_ctx(ctx->gc_parent);
+	else
+		gss_delete_sec_context(&ctx->gc_gss_ctx);
 	kfree(ctx->gc_wire_ctx.data);
 	kfree(ctx->gc_acceptor.data);
 	kfree(ctx);
@@ -1324,6 +2110,7 @@ gss_free_ctx(struct gss_cl_ctx *ctx)
 static void
 gss_free_cred(struct gss_cred *gss_cred)
 {
+	kfree(gss_cred->gc_label);
 	kfree(gss_cred);
 }
 
@@ -1342,6 +2129,7 @@ gss_destroy_nullcred(struct rpc_cred *cred)
 	struct gss_cl_ctx *ctx = rcu_dereference_protected(gss_cred->gc_ctx, 1);
 
 	RCU_INIT_POINTER(gss_cred->gc_ctx, NULL);
+	gss3_free_cred(gss_cred);
 	put_cred(cred->cr_cred);
 	call_rcu(&cred->cr_rcu, gss_free_cred_callback);
 	if (ctx)
@@ -1352,8 +2140,15 @@ gss_destroy_nullcred(struct rpc_cred *cred)
 static void
 gss_destroy_cred(struct rpc_cred *cred)
 {
-	if (test_and_clear_bit(RPCAUTH_CRED_UPTODATE, &cred->cr_flags) != 0)
-		gss_send_destroy_context(cred);
+	struct gss_cred *gss_cred = container_of(cred, struct gss_cred, gc_base);
+
+	if (test_and_clear_bit(RPCAUTH_CRED_UPTODATE, &cred->cr_flags) != 0) {
+		/* Destroying the contexts a child was made on destroys it */
+		if (gss_cred->gc_setup)
+			gss3_send_destroy(gss_cred);
+		else
+			gss_send_destroy_context(cred);
+	}
 	gss_destroy_nullcred(cred);
 }
 
@@ -1382,6 +2177,15 @@ gss_create_cred(struct rpc_auth *auth, struct auth_cred *acred, int flags, gfp_t
 
 	if (!(cred = kzalloc_obj(*cred, gfp)))
 		goto out_err;
+	/* A machine cred stands for the host, and asserts no label */
+	if (gss_auth->gss3_label != RPC_GSS3_LABEL_NONE && !acred->principal) {
+		err = gss3_init_cred(cred, acred->cred, gfp);
+		if (err) {
+			kfree(cred->gc_label);
+			kfree(cred);
+			goto out_err;
+		}
+	}
 
 	rpcauth_init_cred(&cred->gc_base, acred, auth, &gss_credops);
 	/*
@@ -1406,7 +2210,10 @@ gss_cred_init(struct rpc_auth *auth, struct rpc_cred *cred)
 	int err;
 
 	do {
-		err = gss_create_upcall(gss_auth, gss_cred);
+		if (gss_cred->gc_setup)
+			err = gss3_cred_init(gss_cred);
+		else
+			err = gss_create_upcall(gss_auth, gss_cred);
 	} while (err == -EAGAIN);
 	return err;
 }
@@ -1515,6 +2322,8 @@ gss_match(struct auth_cred *acred, struct rpc_cred *rc, int flags)
 		if (gss_cred->gc_principal != NULL)
 			return 0;
 		ret = uid_eq(rc->cr_cred->fsuid, acred->cred->fsuid);
+		if (ret && gss_cred->gc_setup)
+			ret = gss3_match_subject(gss_cred, acred->cred);
 	}
 	return ret;
 }
@@ -1533,6 +2342,7 @@ static int gss_marshal(struct rpc_task *task, struct xdr_stream *xdr)
 	struct gss_cred	*gss_cred = container_of(cred, struct gss_cred,
 						 gc_base);
 	struct gss_cl_ctx	*ctx = gss_cred_get_ctx(cred);
+	struct gss3_create *create = gss_cred->gc_create;
 	__be32		*p, *cred_len;
 	u32             maj_stat = 0;
 	struct xdr_netobj mic;
@@ -1558,8 +2368,8 @@ static int gss_marshal(struct rpc_task *task, struct xdr_stream *xdr)
 		goto expired;
 	trace_rpcgss_seqno(task);
 
-	*p++ = cpu_to_be32(RPC_GSS_VERSION);
-	*p++ = cpu_to_be32(ctx->gc_proc);
+	*p++ = cpu_to_be32(ctx->gc_v);
+	*p++ = cpu_to_be32(create ? RPC_GSS_PROC_CREATE : ctx->gc_proc);
 	*p++ = cpu_to_be32(*req->rq_seqnos);
 	*p++ = cpu_to_be32(gss_cred->gc_service);
 	p = xdr_encode_netobj(p, &ctx->gc_wire_ctx);
@@ -1573,6 +2383,18 @@ static int gss_marshal(struct rpc_task *task, struct xdr_stream *xdr)
 	iov.iov_len = (u8 *)p - (u8 *)iov.iov_base;
 	xdr_buf_from_iov(&iov, &verf_buf);
 
+	/* RFC 7861, 2.7.1.1: the inner context's MIC over the same bytes */
+	if (create && create->inner) {
+		mic.data = create->mic;
+		maj_stat = gss_get_mic(create->inner->gc_gss_ctx, &verf_buf,
+				       &mic);
+		if (maj_stat == GSS_S_CONTEXT_EXPIRED)
+			goto expired;
+		else if (maj_stat != 0)
+			goto bad_mic;
+		create->mic_len = mic.len;
+	}
+
 	p = xdr_reserve_space(xdr, sizeof(*p));
 	if (!p)
 		goto marshal_failed;
@@ -1661,8 +2483,12 @@ gss_refresh(struct rpc_task *task)
 		cred = task->tk_rqstp->rq_cred;
 	}
 
-	if (test_bit(RPCAUTH_CRED_NEW, &cred->cr_flags))
-		ret = gss_refresh_upcall(task);
+	if (test_bit(RPCAUTH_CRED_NEW, &cred->cr_flags)) {
+		if (container_of(cred, struct gss_cred, gc_base)->gc_setup)
+			ret = gss3_refresh(task);
+		else
+			ret = gss_refresh_upcall(task);
+	}
 out:
 	return ret;
 }
@@ -1712,6 +2538,12 @@ gss_validate(struct rpc_task *task, struct xdr_stream *xdr)
 	if (!p)
 		goto validate_failed;
 
+	if (ctx->gc_v == RPC_GSS_VERSION_3) {
+		maj_stat = gss3_verify_hdr_mic(ctx->gc_gss_ctx, task->tk_rqstp,
+					       p, len);
+		goto check;
+	}
+
 	seq = kmalloc(4, GFP_KERNEL);
 	if (!seq)
 		goto validate_failed;
@@ -1719,6 +2551,7 @@ gss_validate(struct rpc_task *task, struct xdr_stream *xdr)
 	/* RFC 2203 5.3.3.1 - compute the checksum of each sequence number in the cache */
 	while (unlikely(maj_stat == GSS_S_BAD_SIG && i < task->tk_rqstp->rq_seqno_count))
 		maj_stat = gss_validate_seqno_mic(ctx, task->tk_rqstp->rq_seqnos[i++], seq, p, len);
+check:
 	if (maj_stat == GSS_S_CONTEXT_EXPIRED)
 		clear_bit(RPCAUTH_CRED_UPTODATE, &cred->cr_flags);
 	if (maj_stat)
@@ -1920,7 +2753,8 @@ static int gss_wrap_req(struct rpc_task *task, struct xdr_stream *xdr)
 	int status;
 
 	status = -EIO;
-	if (ctx->gc_proc != RPC_GSS_PROC_DATA) {
+	/* RFC 7861, Section 2.7: CREATE's call data is wrapped like DATA's */
+	if (ctx->gc_proc != RPC_GSS_PROC_DATA && !gss_cred->gc_create) {
 		/* The spec seems a little ambiguous here, but I think that not
 		 * wrapping context destruction requests makes the most sense.
 		 */
@@ -2162,7 +2996,7 @@ gss_unwrap_resp(struct rpc_task *task, struct xdr_stream *xdr)
 	struct gss_cl_ctx *ctx = gss_cred_get_ctx(cred);
 	int status = -EIO;
 
-	if (ctx->gc_proc != RPC_GSS_PROC_DATA)
+	if (ctx->gc_proc != RPC_GSS_PROC_DATA && !gss_cred->gc_create)
 		goto out_decode;
 	switch (gss_cred->gc_service) {
 	case RPC_GSS_SVC_NONE:
@@ -2263,6 +3097,9 @@ static int __init init_rpcsec_gss(void)
 {
 	int err = 0;
 
+	gss3_wq = alloc_workqueue("rpcsec_gss3", WQ_UNBOUND | WQ_MEM_RECLAIM, 0);
+	if (!gss3_wq)
+		return -ENOMEM;
 	err = rpcauth_register(&authgss_ops);
 	if (err)
 		goto out;
@@ -2279,6 +3116,7 @@ static int __init init_rpcsec_gss(void)
 out_unregister:
 	rpcauth_unregister(&authgss_ops);
 out:
+	destroy_workqueue(gss3_wq);
 	return err;
 }
 
@@ -2287,7 +3125,9 @@ static void __exit exit_rpcsec_gss(void)
 	unregister_pernet_subsys(&rpcsec_gss_net_ops);
 	gss_svc_shutdown();
 	rpcauth_unregister(&authgss_ops);
+	destroy_workqueue(gss3_wq);
 	rcu_barrier(); /* Wait for completion of call_rcu()'s */
+	rcu_barrier(); /* and of those a child context's callback made */
 }
 
 MODULE_ALIAS("rpc-auth-6");
diff --git a/net/sunrpc/clnt.c b/net/sunrpc/clnt.c
index ad0a0d03ca76..b46b47f01988 100644
--- a/net/sunrpc/clnt.c
+++ b/net/sunrpc/clnt.c
@@ -63,6 +63,7 @@ static void	call_status(struct rpc_task *task);
 static void	call_transmit_status(struct rpc_task *task);
 static void	call_refresh(struct rpc_task *task);
 static void	call_refreshresult(struct rpc_task *task);
+static void	call_refreshwaited(struct rpc_task *task);
 static void	call_connect(struct rpc_task *task);
 static void	call_connect_status(struct rpc_task *task);
 
@@ -295,11 +296,13 @@ static void rpc_clnt_set_nodename(struct rpc_clnt *clnt, const char *nodename)
 
 static int rpc_client_register(struct rpc_clnt *clnt,
 			       rpc_authflavor_t pseudoflavor,
-			       const char *client_name)
+			       const char *client_name,
+			       enum rpc_gss3_label gss3_label)
 {
 	struct rpc_auth_create_args auth_args = {
 		.pseudoflavor = pseudoflavor,
 		.target_name = client_name,
+		.gss3_label = gss3_label,
 	};
 	struct rpc_auth *auth;
 	struct net *net = rpc_net_ns(clnt);
@@ -434,7 +437,8 @@ static struct rpc_clnt * rpc_new_client(const struct rpc_create_args *args,
 	rpc_clnt_set_nodename(clnt, nodename);
 
 	rpc_sysfs_client_setup(clnt, xps, rpc_net_ns(clnt));
-	err = rpc_client_register(clnt, args->authflavor, args->client_name);
+	err = rpc_client_register(clnt, args->authflavor, args->client_name,
+				  RPC_GSS3_LABEL_NONE);
 	if (err)
 		goto out_no_path;
 	if (parent)
@@ -742,6 +746,7 @@ int rpc_switch_client_transport(struct rpc_clnt *clnt,
 		const struct rpc_timeout *timeout)
 {
 	const struct rpc_timeout *old_timeo;
+	enum rpc_gss3_label gss3_label;
 	rpc_authflavor_t pseudoflavor;
 	struct rpc_xprt_switch *xps, *oldxps;
 	struct rpc_xprt *xprt, *old;
@@ -760,6 +765,7 @@ int rpc_switch_client_transport(struct rpc_clnt *clnt,
 	}
 
 	pseudoflavor = clnt->cl_auth->au_flavor;
+	gss3_label = clnt->cl_auth->au_gss3_label;
 
 	old_timeo = clnt->cl_timeout;
 	old = rpc_clnt_set_transport(clnt, xprt, timeout);
@@ -783,7 +789,7 @@ int rpc_switch_client_transport(struct rpc_clnt *clnt,
 	 * contexts in particular are between a single
 	 * client and server.
 	 */
-	err = rpc_client_register(clnt, pseudoflavor, NULL);
+	err = rpc_client_register(clnt, pseudoflavor, NULL, gss3_label);
 	if (err)
 		goto out_revert;
 
@@ -799,7 +805,7 @@ int rpc_switch_client_transport(struct rpc_clnt *clnt,
 	xps = xprt_iter_xchg_switch(&clnt->cl_xpi, oldxps);
 	rpc_clnt_set_transport(clnt, old, old_timeo);
 	clnt->cl_parent = parent;
-	rpc_client_register(clnt, pseudoflavor, NULL);
+	rpc_client_register(clnt, pseudoflavor, NULL, gss3_label);
 	xprt_switch_put(xps);
 	xprt_put(xprt);
 	trace_rpc_clnt_replace_xprt_err(clnt);
@@ -1918,29 +1924,24 @@ call_refresh(struct rpc_task *task)
 	task->tk_action = call_refreshresult;
 	task->tk_status = 0;
 	task->tk_client->cl_stats->rpcauthrefresh++;
-	rpcauth_refreshcred(task);
+	if (rpcauth_refreshcred(task) > 0) {
+		/* The set-up sends an RPC: free the slot for it, but keep the cred */
+		put_rpccred(task->tk_wait_cred);
+		task->tk_wait_cred = get_rpccred(task->tk_rqstp->rq_cred);
+		xprt_release(task);
+		task->tk_action = call_refreshwaited;
+	}
 }
 
-/*
- * 2a.	Process the results of a credential refresh
- */
+/* Retry a credential refresh that failed with @status, or end the call */
 static void
-call_refreshresult(struct rpc_task *task)
+rpc_refresh_failed(struct rpc_task *task, int status)
 {
-	int status = task->tk_status;
-
-	task->tk_status = 0;
-	task->tk_action = call_refresh;
 	switch (status) {
 	case 0:
-		if (rpcauth_uptodatecred(task)) {
-			task->tk_action = call_allocate;
-			return;
-		}
 		/* Use rate-limiting and a max number of retries if refresh
 		 * had status 0 but failed to update the cred.
 		 */
-		fallthrough;
 	case -ETIMEDOUT:
 		rpc_delay(task, 3*HZ);
 		fallthrough;
@@ -1961,6 +1962,43 @@ call_refreshresult(struct rpc_task *task)
 	rpc_call_rpcerror(task, status);
 }
 
+/*
+ * 2a.	Process the results of a credential refresh
+ */
+static void
+call_refreshresult(struct rpc_task *task)
+{
+	int status = task->tk_status;
+
+	task->tk_status = 0;
+	task->tk_action = call_refresh;
+	if (status == 0 && rpcauth_uptodatecred(task)) {
+		task->tk_action = call_allocate;
+		return;
+	}
+	rpc_refresh_failed(task, status);
+}
+
+/*
+ * 2a'.	Woken, without a slot, after the credential was set up
+ */
+static void
+call_refreshwaited(struct rpc_task *task)
+{
+	int status = task->tk_status;
+
+	task->tk_status = 0;
+	task->tk_action = call_reserve;
+	/* The server did not answer the set-up: as if it was this call */
+	if (status == -ETIMEDOUT && !RPC_IS_SOFT(task))
+		rpc_delay(task, 3 * HZ);
+	else if (status == -ETIMEDOUT)
+		rpc_call_rpcerror(task, task->tk_flags & RPC_TASK_TIMEOUT ?
+					-ETIMEDOUT : -EIO);
+	else if (status)
+		rpc_refresh_failed(task, status);
+}
+
 /*
  * 2b.	Allocate the buffer. For details, see sched.c:rpc_malloc.
  *	(Note: buffer memory is freed in xprt_release).
diff --git a/net/sunrpc/sched.c b/net/sunrpc/sched.c
index 016f16ca5779..25e4456a76d5 100644
--- a/net/sunrpc/sched.c
+++ b/net/sunrpc/sched.c
@@ -868,6 +868,7 @@ void rpc_signal_task(struct rpc_task *task)
 	if (queue)
 		rpc_wake_up_queued_task(queue, task);
 }
+EXPORT_SYMBOL_GPL(rpc_signal_task);
 
 void rpc_task_try_cancel(struct rpc_task *task, int error)
 {
@@ -1203,6 +1204,9 @@ static void rpc_release_resources_task(struct rpc_task *task)
 			put_cred(task->tk_msg.rpc_cred);
 		task->tk_msg.rpc_cred = NULL;
 	}
+	/* Destroying the cred may send an RPC on the client */
+	put_rpccred(task->tk_wait_cred);
+	task->tk_wait_cred = NULL;
 	rpc_task_release_client(task);
 }
 
-- 
2.56.0


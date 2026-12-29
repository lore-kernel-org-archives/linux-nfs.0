Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562006;
	b=xacLG38rH5vaL1OqQCQt+ElHJEJfyUQNBlUGR3qeCp4ZXAnzMHMy0Z2SRA/4IkRKtbW+
	 NZuNFeTg5HRK/1TBrLL82p3YxCLyRnGuWOgzpPLtO9MUkDyIuBpF8lvH0+xpeA6u2DcJW
	 MNyNU1qakQabO0C3nbkjIl5gqHAoWC1PblvRuJXMMjsBiv0Rr9XWhPJCPcLTb2Zo7roF+
	 laXGCy83bSOrxREZJorjh2Bqge4R8jyQ8WK45HMs79YtjkhoqHna96rwTNnNFG8mzdMEs
	 NmGa1FdGPt6uP6g3a5cqZqZWli2EUk0RKSxsFL+BnHiP2fcOjbTCh9UExX3F3Qap2aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BnnUTouzyHtmAmM7xdRql+J9r6Mg4aHy/zYmAFs4Ngo=;
	b=Zd8uEVN4+lN/OKCRfdM2jviuyC3XGtg88fWOWkKBeKSXKEagWTJ0SQv/nK3o4rKNe6Pi
	 mdIa4D1lBMxS1L1X60knei/XUcSgkRivXUDpq8OLG3ycvsteOTJfJK3lCy8ONm2cKH9Gl
	 rc+mo5Du1mgxITGvgwZYrixDVMgJ4WlHeqvjNvFKh3usKHlcZvB0gSLcBja5h1LQbXp6S
	 TKaNnomYTxIxBAP29zATFXGgR0b4E9m37QcCEFOmh0wvKyH5QwVCzpksQBKlVznyCc7Ts
	 hYc+nixy4sctV05O8ItJNcresCfzEutlAR+atsvqRSeQMeJTKDfLF9EdtYe/CIen4MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mH02qDyy;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B11B606A693
	for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 16:33:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B11B606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mH02qDyy
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso2216046a12.3
        for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 08:33:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798562005; x=1799166805; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BnnUTouzyHtmAmM7xdRql+J9r6Mg4aHy/zYmAFs4Ngo=;
        b=mH02qDyyszhx9LicWJIH37wlCaLh/YgoW8dcCv2MW6rxsMaIg5LWrXOXovWAfIIO0d
         TUYfqo4YIrN1VhkJMCgrPHJisc0or9JiJmGsZeBAuwi41N3LEqbg0SMTA2k+iTXURGJ7
         LCTpq68fMnIDMu1Sst3mtaYRAvbKE+QArz9tvPAYdTwBLIlVTZ6L4jUHI1S5u71yyTM2
         X5cchdxIP/c9HlziqQ7rDyxN8hYdeQpul3JVa+XC4ywaNoSDcCR8U6KnnH/ESFxOyt3G
         labj4eJYOgOrfdefz0G+yALsn4MjPb7K3Vzmiii8dJ6qgQSslkdsDCXWWSwWehAr1dVp
         c0ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562005; x=1799166805;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BnnUTouzyHtmAmM7xdRql+J9r6Mg4aHy/zYmAFs4Ngo=;
        b=QuifFlef20PZul/KpAtViC1J5Alg7AWODXxIvCO9HFpd83Hazg/dVkaoAo04WQNDPP
         TJJLlGqzgNwsuUEGLbtuPMucP/SbyUHDcRIlxC3yfyXs84YFY5KVuZlPsRu21COG7pbo
         /F5FDsDeYLf2o5wXvZHhBi8snw65UkR/PxtsNgNbLDVHrq4Gvrc8qv+5DnuOWdnVKrNq
         j39rC0Gbz9xzbn7WEkqsYykasA4pv10vkIy9JXtD7o9rYJb9Yj3J5QANKtzZ20tYjPLv
         yVEn8aWhQD8FQduHrVCy/29B5xqn0XKpb0jUf9UVrxWqHHxNpsNSGqT/zaiW0ICRKePo
         Ck3w==
X-Gm-Message-State: AB4q+uHL4C4bu4BJsysMXVmZCOApA9ON3pSD1nsFywvaowx6oTmF73RY
	WFNrab/EbSeCi4Xcx44TWh5VPmUxUF4IUtBlY45V6kobdN3crkEvWg/urtBDsI7a
X-Gm-Gg: AZFdTZfSZKIIjttwYeLCxi8lYMyYkKyvOJqXbZ07zFkUJhmqjqynqCGd23e8KbIZyYo
	qOZ+9it7CjMcy0sVqnJm+5SOqCksRBBsdiXuGG73rjEB4ke189focgSte5gFwf58Yfa3ieAApSn
	y0CxFLJu8tku28DWemlXOMhqVguHixCK4SgJ/0JaLEb2C8yTfl0JpQ64VJAXG0Nd0tQS855a/gb
	ulxiY0rkvLRMI+M5aF0NcM/U/SsArBZLEakE9SekbzOnTFmPGk64YaiP9Vtwvn0k6iqHKPlydGI
	uJNcVM3XLp5fYRJ5UUbj7LWkRX9UwKiMwkxR50SlRSqN6J0eLIKRMgXLzvVtD9vbse9QJyzIqwm
	KHjdtnRXDUQRZ/fFe9eRckzHLhb/6juimmfe5+7MazTOUsiP0WS5/xMtZh9Qgcr5BCh6kBqW7Bh
	J+ZodfKlGoBQpOCwnSvyUrpzf8mkrqwsR+iAUbUMMzYfUf5k2JvZwK84BPU1KmXcaBZSwaXQ/0/
	moPUFDScQhe1h+I5gACypdxPzZjZY8vFnPVwFafyGEEQ7eQiB6tMhJolCMe1SM3gvwACIpCsDzy
	LshXyohy5wkWce8aWdtlAD73+QzJNdqhrCiWx416Ksb6DRk06KuUyLQolwhqrD4F9oV8/cpPHyb
	Ezon2Hp4ECMdAINsMSded+ODvzqVHr3KjY97vaCRC+rrBvRrBmNx9qAoQ7U8gSzpcWcKTs9Fwv8
	Y=
X-Received: by 2002:a17:90b:3c83:b0:3bb:b70d:c741 with SMTP id 98e67ed59e1d1-3bbbb7d9f7dmr16517096a91.58.1798562004483;
        Tue, 29 Dec 2026 08:33:24 -0800 (PST)
Received: from fedora (n49-177-87-40.rdl1.qld.optusnet.com.au. [49.177.87.40])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm5184322a91.7.2026.12.29.08.33.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:33:24 -0800 (PST)
From: Ronnie Sahlberg <ronniesahlberg@gmail.com>
To: linux-nfs@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	selinux@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 11/14] NFS: Add a gss3label mount option
Date: Wed, 30 Dec 2026 02:32:19 +1000
Message-ID: <20261229163222.2650404-12-ronniesahlberg@gmail.com>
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

Add "gss3label=none|user|host" for sec=krb5* mounts. With "user" or
"host", each request asserts the LSM label of the calling process with
RPCSEC_GSSv3, on the user's authority alone (needs krb5i or krb5p) or
vouched for by the host's machine credential (needs krb5p).

On such mounts, compare the LSM subject as well as the uid for open
contexts, state owners, the access cache and merging of writes, and
truncate a file as the caller rather than as the subject its delegation
was granted to. The clients for NFSv3 ACLs and for security negotiation
assert labels too. pNFS and LOCALIO are not used, as their I/O bypasses
the main client.

Mounts with different gss3label options do not share a superblock, and a
remount cannot change the option.

Signed-off-by: Ronnie Sahlberg <ronniesahlberg@gmail.com>

# Conflicts:
#	include/linux/nfs_fs.h
---
 fs/nfs/client.c           | 16 ++++++++++++++++
 fs/nfs/dir.c              | 24 ++++++++++++++++++++----
 fs/nfs/fs_context.c       | 14 ++++++++++++++
 fs/nfs/inode.c            |  3 ++-
 fs/nfs/internal.h         | 31 ++++++++++++++++++++++++++++++-
 fs/nfs/nfs3client.c       |  5 +++++
 fs/nfs/nfs4client.c       |  1 +
 fs/nfs/nfs4namespace.c    |  4 ++++
 fs/nfs/nfs4proc.c         | 19 +++++++++++++++++--
 fs/nfs/nfs4state.c        |  4 ++--
 fs/nfs/pagelist.c         | 11 +++++++----
 fs/nfs/pnfs.c             |  3 +++
 fs/nfs/super.c            |  8 ++++++++
 fs/nfs/write.c            | 11 +++++++----
 include/linux/nfs_fs.h    |  2 ++
 include/linux/nfs_fs_sb.h |  1 +
 16 files changed, 139 insertions(+), 18 deletions(-)

diff --git a/fs/nfs/client.c b/fs/nfs/client.c
index ea99b3c1057a..cd381f129b9c 100644
--- a/fs/nfs/client.c
+++ b/fs/nfs/client.c
@@ -673,6 +673,20 @@ int nfs_init_server_rpcclient(struct nfs_server *server,
 	if (server->flags & NFS_MOUNT_SOFT)
 		server->client->cl_softrtry = 1;
 
+	/* Each request asserts the label of the subject it is made as */
+	if (server->gss3_label != RPC_GSS3_LABEL_NONE) {
+		int err = nfs_set_gss3_label(server, server->client);
+
+		if (err) {
+			pr_warn("NFS: cannot assert labels (gss3label=%s needs sec=krb5%s): %d\n",
+				server->gss3_label == RPC_GSS3_LABEL_HOST ?
+				"host" : "user",
+				server->gss3_label == RPC_GSS3_LABEL_HOST ?
+				"p" : "i or krb5p", err);
+			return err;
+		}
+	}
+
 	nfs_sysfs_link_rpc_client(server, server->client, NULL);
 	return 0;
 }
@@ -828,6 +842,7 @@ static int nfs_init_server(struct nfs_server *server,
 
 	server->port = ctx->nfs_server.port;
 	server->auth_info = ctx->auth_info;
+	server->gss3_label = ctx->gss3_label;
 
 	error = nfs_init_server_rpcclient(server, &timeparms,
 					  ctx->selected_flavor);
@@ -1032,6 +1047,7 @@ void nfs_server_copy_userdata(struct nfs_server *target, struct nfs_server *sour
 	target->options = source->options;
 	target->auth_info = source->auth_info;
 	target->port = source->port;
+	target->gss3_label = source->gss3_label;
 }
 EXPORT_SYMBOL_GPL(nfs_server_copy_userdata);
 
diff --git a/fs/nfs/dir.c b/fs/nfs/dir.c
index 49437037f948..34d720c06e3c 100644
--- a/fs/nfs/dir.c
+++ b/fs/nfs/dir.c
@@ -3023,7 +3023,7 @@ void nfs_access_zap_cache(struct inode *inode)
 }
 EXPORT_SYMBOL_GPL(nfs_access_zap_cache);
 
-static int access_cmp(const struct cred *a, const struct nfs_access_entry *b)
+static int access_cmp_ids(const struct cred *a, const struct nfs_access_entry *b)
 {
 	struct group_info *ga, *gb;
 	int g;
@@ -3060,6 +3060,19 @@ static int access_cmp(const struct cred *a, const struct nfs_access_entry *b)
 	return 0;
 }
 
+/* With RPCSEC_GSSv3 labels, what a subject may access is its own */
+static int access_cmp(const struct inode *inode, const struct cred *a,
+		      const struct nfs_access_entry *b)
+{
+	struct lsm_prop pa = { };
+	int cmp = access_cmp_ids(a, b);
+
+	if (cmp || NFS_SERVER(inode)->gss3_label == RPC_GSS3_LABEL_NONE)
+		return cmp;
+	security_cred_getlsmprop(a, &pa);
+	return memcmp(&pa, &b->lsmprop, sizeof(pa));
+}
+
 static struct nfs_access_entry *nfs_access_search_rbtree(struct inode *inode, const struct cred *cred)
 {
 	struct rb_node *n = NFS_I(inode)->access_cache.rb_node;
@@ -3067,7 +3080,7 @@ static struct nfs_access_entry *nfs_access_search_rbtree(struct inode *inode, co
 	while (n != NULL) {
 		struct nfs_access_entry *entry =
 			rb_entry(n, struct nfs_access_entry, rb_node);
-		int cmp = access_cmp(cred, entry);
+		int cmp = access_cmp(inode, cred, entry);
 
 		if (cmp < 0)
 			n = n->rb_left;
@@ -3162,7 +3175,7 @@ static int nfs_access_get_cached_rcu(struct inode *inode, const struct cred *cre
 	lh = rcu_dereference(list_tail_rcu(&nfsi->access_cache_entry_lru));
 	cache = list_entry(lh, struct nfs_access_entry, lru);
 	if (lh == &nfsi->access_cache_entry_lru ||
-	    access_cmp(cred, cache) != 0)
+	    access_cmp(inode, cred, cache) != 0)
 		cache = NULL;
 	if (cache == NULL)
 		goto out;
@@ -3206,7 +3219,7 @@ static void nfs_access_add_rbtree(struct inode *inode,
 	while (*p != NULL) {
 		parent = *p;
 		entry = rb_entry(parent, struct nfs_access_entry, rb_node);
-		cmp = access_cmp(cred, entry);
+		cmp = access_cmp(inode, cred, entry);
 
 		if (cmp < 0)
 			p = &parent->rb_left;
@@ -3238,6 +3251,9 @@ void nfs_access_add_cache(struct inode *inode, struct nfs_access_entry *set,
 	cache->fsuid = cred->fsuid;
 	cache->fsgid = cred->fsgid;
 	cache->group_info = get_group_info(cred->group_info);
+	memset(&cache->lsmprop, 0, sizeof(cache->lsmprop));
+	if (NFS_SERVER(inode)->gss3_label != RPC_GSS3_LABEL_NONE)
+		security_cred_getlsmprop(cred, &cache->lsmprop);
 	cache->mask = set->mask;
 	cache->timestamp = ktime_get_ns();
 
diff --git a/fs/nfs/fs_context.c b/fs/nfs/fs_context.c
index 0f65cd4aa591..fb166342bc07 100644
--- a/fs/nfs/fs_context.c
+++ b/fs/nfs/fs_context.c
@@ -57,6 +57,7 @@ enum nfs_param {
 	Opt_hard,
 	Opt_intr,
 	Opt_local_lock,
+	Opt_gss3label,
 	Opt_lock,
 	Opt_lookupcache,
 	Opt_migration,
@@ -121,6 +122,13 @@ enum {
 	Opt_local_lock_posix,
 };
 
+static const struct constant_table nfs_param_enums_gss3label[] = {
+	{ "none",	RPC_GSS3_LABEL_NONE },
+	{ "user",	RPC_GSS3_LABEL_USER },
+	{ "host",	RPC_GSS3_LABEL_HOST },
+	{}
+};
+
 static const struct constant_table nfs_param_enums_local_lock[] = {
 	{ "all",		Opt_local_lock_all },
 	{ "flock",	Opt_local_lock_flock },
@@ -179,6 +187,7 @@ static const struct fs_parameter_spec nfs_fs_parameters[] = {
 	__fsparam(NULL, "intr",		Opt_intr,
 		  fs_param_neg_with_no|fs_param_deprecated, NULL),
 	fsparam_enum  ("local_lock",	Opt_local_lock, nfs_param_enums_local_lock),
+	fsparam_enum  ("gss3label",	Opt_gss3label, nfs_param_enums_gss3label),
 	fsparam_flag_no("lock",		Opt_lock),
 	fsparam_enum  ("lookupcache",	Opt_lookupcache, nfs_param_enums_lookupcache),
 	fsparam_flag_no("migration",	Opt_migration),
@@ -993,6 +1002,10 @@ static int nfs_fs_context_parse_param(struct fs_context *fc,
 			goto out_invalid_value;
 		}
 		break;
+	case Opt_gss3label:
+		trace_nfs_mount_assign(param->key, param->string);
+		ctx->gss3_label = result.uint_32;
+		break;
 	case Opt_local_lock:
 		trace_nfs_mount_assign(param->key, param->string);
 		switch (result.uint_32) {
@@ -1726,6 +1739,7 @@ static int nfs_init_fs_context(struct fs_context *fc)
 		ctx->nfs_server.addrlen	= nfss->nfs_client->cl_addrlen;
 		ctx->version		= nfss->nfs_client->rpc_ops->version;
 		ctx->minorversion	= nfss->nfs_client->cl_minorversion;
+		ctx->gss3_label		= nfss->gss3_label;
 
 		memcpy(&ctx->nfs_server._address, &nfss->nfs_client->cl_addr,
 			ctx->nfs_server.addrlen);
diff --git a/fs/nfs/inode.c b/fs/nfs/inode.c
index 5a682f74d7d1..e562b61fc113 100644
--- a/fs/nfs/inode.c
+++ b/fs/nfs/inode.c
@@ -1344,7 +1344,8 @@ struct nfs_open_context *nfs_find_open_context(struct inode *inode, const struct
 
 	rcu_read_lock();
 	list_for_each_entry_rcu(pos, &nfsi->open_files, list) {
-		if (cred != NULL && cred_fscmp(pos->cred, cred) != 0)
+		if (cred != NULL &&
+		    nfs_cred_cmp(NFS_SERVER(inode), pos->cred, cred) != 0)
 			continue;
 		if ((pos->mode & (FMODE_READ|FMODE_WRITE)) != mode)
 			continue;
diff --git a/fs/nfs/internal.h b/fs/nfs/internal.h
index 5af6a032f145..b73c71604f62 100644
--- a/fs/nfs/internal.h
+++ b/fs/nfs/internal.h
@@ -116,6 +116,7 @@ struct nfs_fs_context {
 	unsigned short		mountfamily;
 	bool			has_sec_mnt_opts;
 	int			lock_status;
+	enum rpc_gss3_label	gss3_label;
 
 	struct {
 		union {
@@ -320,10 +321,38 @@ void nfs_free_request(struct nfs_page *req);
 struct nfs_pgio_mirror *
 nfs_pgio_current_mirror(struct nfs_pageio_descriptor *desc);
 
+/* Have an RPC client made for @server assert labels, if the mount does */
+static inline int nfs_set_gss3_label(const struct nfs_server *server,
+				     struct rpc_clnt *clnt)
+{
+	if (server->gss3_label == RPC_GSS3_LABEL_NONE)
+		return 0;
+	return rpcauth_set_gss3_label(clnt, server->gss3_label);
+}
+
+/*
+ * Compare two creds as NFS does, and also their LSM subjects where each
+ * request asserts its subject's label with RPCSEC_GSSv3: what one subject
+ * was allowed to open or access, another may not be.
+ */
+static inline int nfs_cred_cmp(const struct nfs_server *server,
+			       const struct cred *a, const struct cred *b)
+{
+	struct lsm_prop pa = { }, pb = { };
+	int cmp = cred_fscmp(a, b);
+
+	if (cmp || server->gss3_label == RPC_GSS3_LABEL_NONE)
+		return cmp;
+	security_cred_getlsmprop(a, &pa);
+	security_cred_getlsmprop(b, &pb);
+	return memcmp(&pa, &pb, sizeof(pa));
+}
+
 static inline bool nfs_match_open_context(const struct nfs_open_context *ctx1,
 		const struct nfs_open_context *ctx2)
 {
-	return cred_fscmp(ctx1->cred, ctx2->cred) == 0 && ctx1->state == ctx2->state;
+	return nfs_cred_cmp(NFS_SB(ctx1->dentry->d_sb), ctx1->cred,
+			    ctx2->cred) == 0 && ctx1->state == ctx2->state;
 }
 
 /* nfs2xdr.c */
diff --git a/fs/nfs/nfs3client.c b/fs/nfs/nfs3client.c
index d4217a352a8a..379cb3988dd0 100644
--- a/fs/nfs/nfs3client.c
+++ b/fs/nfs/nfs3client.c
@@ -34,6 +34,11 @@ static void nfs_init_server_aclclient(struct nfs_server *server)
 	server->client_acl = rpc_bind_new_program(server->client, &nfsacl_program, 3);
 	if (IS_ERR(server->client_acl))
 		goto out_noacl;
+	if (nfs_set_gss3_label(server, server->client_acl)) {
+		rpc_shutdown_client(server->client_acl);
+		server->client_acl = ERR_PTR(-EINVAL);
+		goto out_noacl;
+	}
 
 	nfs_sysfs_link_rpc_client(server, server->client_acl, NULL);
 
diff --git a/fs/nfs/nfs4client.c b/fs/nfs/nfs4client.c
index 440f8496b717..dadffe1e06be 100644
--- a/fs/nfs/nfs4client.c
+++ b/fs/nfs/nfs4client.c
@@ -1001,6 +1001,7 @@ static int nfs4_init_server(struct nfs_server *server, struct fs_context *fc)
 	server->flags = ctx->flags;
 	server->options = ctx->options;
 	server->auth_info = ctx->auth_info;
+	server->gss3_label = ctx->gss3_label;
 
 	/* Use the first specified auth flavor. If this flavor isn't
 	 * allowed by the server, use the SECINFO path to try the
diff --git a/fs/nfs/nfs4namespace.c b/fs/nfs/nfs4namespace.c
index 2a03f02bba7c..cfb3e9aaa765 100644
--- a/fs/nfs/nfs4namespace.c
+++ b/fs/nfs/nfs4namespace.c
@@ -228,6 +228,10 @@ static struct rpc_clnt *nfs_find_best_sec(struct rpc_clnt *clnt,
 				new = rpc_clone_client_set_auth(clnt, pflavor);
 				if (IS_ERR(new))
 					continue;
+				if (nfs_set_gss3_label(server, new)) {
+					rpc_shutdown_client(new);
+					continue;
+				}
 				/**
 				* Check that the user actually can use the
 				* flavor. This is mostly for RPC_AUTH_GSS
diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
index 6759fa61b9b4..9c6fcc01b45f 100644
--- a/fs/nfs/nfs4proc.c
+++ b/fs/nfs/nfs4proc.c
@@ -3371,7 +3371,10 @@ static int _nfs4_do_setattr(struct inode *inode,
 zero_stateid:
 		nfs4_stateid_copy(&arg->stateid, &zero_stateid);
 	}
-	if (delegation_cred)
+	/* With labels, the server has to judge the caller, not who got the delegation */
+	if (delegation_cred &&
+	    (server->gss3_label == RPC_GSS3_LABEL_NONE ||
+	     !nfs_cred_cmp(server, cred ?: current_cred(), delegation_cred)))
 		msg.rpc_cred = delegation_cred;
 
 	status = nfs4_call_sync(server->client, server, &msg, &arg->seq_args, &res->seq_res, 1);
@@ -4249,6 +4252,8 @@ static int nfs4_lookup_root_sec(struct nfs_server *server,
 	auth = rpcauth_create(&auth_args, server->client);
 	if (IS_ERR(auth))
 		return -EACCES;
+	if (nfs_set_gss3_label(server, server->client))
+		return -EACCES;
 	return nfs4_lookup_root(server, fhandle, fattr);
 }
 
@@ -4727,7 +4732,17 @@ nfs4_proc_lookup_mountpoint(struct inode *dir, struct dentry *dentry,
 					 fhandle, fattr);
 	if (status < 0)
 		return ERR_PTR(status);
-	return (client == NFS_CLIENT(dir)) ? rpc_clone_client(client) : client;
+	if (client != NFS_CLIENT(dir))
+		return client;
+	client = rpc_clone_client(client);
+	if (IS_ERR(client))
+		return client;
+	status = nfs_set_gss3_label(NFS_SERVER(dir), client);
+	if (status) {
+		rpc_shutdown_client(client);
+		return ERR_PTR(status);
+	}
+	return client;
 }
 
 static int _nfs4_proc_lookupp(struct inode *inode,
diff --git a/fs/nfs/nfs4state.c b/fs/nfs/nfs4state.c
index 8cd178f1da4c..1edb620b6523 100644
--- a/fs/nfs/nfs4state.c
+++ b/fs/nfs/nfs4state.c
@@ -382,7 +382,7 @@ nfs4_find_state_owner_locked(struct nfs_server *server, const struct cred *cred)
 	while (*p != NULL) {
 		parent = *p;
 		sp = rb_entry(parent, struct nfs4_state_owner, so_server_node);
-		cmp = cred_fscmp(cred, sp->so_cred);
+		cmp = nfs_cred_cmp(server, cred, sp->so_cred);
 
 		if (cmp < 0)
 			p = &parent->rb_left;
@@ -409,7 +409,7 @@ nfs4_insert_state_owner_locked(struct nfs4_state_owner *new)
 	while (*p != NULL) {
 		parent = *p;
 		sp = rb_entry(parent, struct nfs4_state_owner, so_server_node);
-		cmp = cred_fscmp(new->so_cred, sp->so_cred);
+		cmp = nfs_cred_cmp(server, new->so_cred, sp->so_cred);
 
 		if (cmp < 0)
 			p = &parent->rb_left;
diff --git a/fs/nfs/pagelist.c b/fs/nfs/pagelist.c
index 71f0ce2bc4ea..450fe8766477 100644
--- a/fs/nfs/pagelist.c
+++ b/fs/nfs/pagelist.c
@@ -1008,10 +1008,13 @@ static int nfs_generic_pg_pgios(struct nfs_pageio_descriptor *desc)
 	if (ret == 0) {
 		struct nfs_client *clp = NFS_SERVER(hdr->inode)->nfs_client;
 
-		struct nfsd_file *localio =
-			nfs_local_open_fh(clp, hdr->cred, hdr->args.fh,
-					  &hdr->args.context->nfl,
-					  hdr->args.context->mode);
+		struct nfsd_file *localio = NULL;
+
+		/* LOCALIO does not assert the label */
+		if (NFS_SERVER(hdr->inode)->gss3_label == RPC_GSS3_LABEL_NONE)
+			localio = nfs_local_open_fh(clp, hdr->cred, hdr->args.fh,
+						    &hdr->args.context->nfl,
+						    hdr->args.context->mode);
 
 		if (NFS_SERVER(hdr->inode)->nfs_client->cl_minorversion)
 			task_flags = RPC_TASK_MOVEABLE;
diff --git a/fs/nfs/pnfs.c b/fs/nfs/pnfs.c
index 14f4a4b12ffd..51cfc15a0a86 100644
--- a/fs/nfs/pnfs.c
+++ b/fs/nfs/pnfs.c
@@ -167,6 +167,9 @@ set_pnfs_layoutdriver(struct nfs_server *server, const struct nfs_fh *mntfh,
 
 	if (fsinfo->nlayouttypes == 0)
 		goto out_no_driver;
+	/* I/O to the data servers would not assert the label */
+	if (server->gss3_label != RPC_GSS3_LABEL_NONE)
+		goto out_no_driver;
 	if (!(server->nfs_client->cl_exchange_flags &
 		 (EXCHGID4_FLAG_USE_NON_PNFS | EXCHGID4_FLAG_USE_PNFS_MDS))) {
 		printk(KERN_ERR "NFS: %s: cl_exchange_flags 0x%x\n",
diff --git a/fs/nfs/super.c b/fs/nfs/super.c
index 99e883e7a489..2daff9570be4 100644
--- a/fs/nfs/super.c
+++ b/fs/nfs/super.c
@@ -515,6 +515,11 @@ static void nfs_show_mount_options(struct seq_file *m, struct nfs_server *nfss,
 			seq_puts(m, ",lookupcache=pos");
 	}
 
+	if (nfss->gss3_label == RPC_GSS3_LABEL_USER)
+		seq_puts(m, ",gss3label=user");
+	else if (nfss->gss3_label == RPC_GSS3_LABEL_HOST)
+		seq_puts(m, ",gss3label=host");
+
 	local_flock = nfss->flags & NFS_MOUNT_LOCAL_FLOCK;
 	local_fcntl = nfss->flags & NFS_MOUNT_LOCAL_FCNTL;
 
@@ -986,6 +991,7 @@ nfs_compare_remount_data(struct nfs_server *nfss,
 	    ctx->wsize != nfss->wsize ||
 	    ctx->version != nfss->nfs_client->rpc_ops->version ||
 	    ctx->minorversion != nfss->nfs_client->cl_minorversion ||
+	    ctx->gss3_label != nfss->gss3_label ||
 	    ctx->retrans != nfss->client->cl_timeout->to_retries ||
 	    !nfs_auth_info_match(&ctx->auth_info, nfss->client->cl_auth->au_flavor) ||
 	    ctx->acregmin != nfss->acregmin / HZ ||
@@ -1125,6 +1131,8 @@ static int nfs_compare_mount_options(const struct super_block *s, const struct n
 		goto Ebusy;
 	if (clnt_a->cl_auth->au_flavor != clnt_b->cl_auth->au_flavor)
 		goto Ebusy;
+	if (a->gss3_label != b->gss3_label)
+		goto Ebusy;
 	return 1;
 Ebusy:
 	return 0;
diff --git a/fs/nfs/write.c b/fs/nfs/write.c
index 0b42d31f7a75..37e2f27e9461 100644
--- a/fs/nfs/write.c
+++ b/fs/nfs/write.c
@@ -1764,7 +1764,7 @@ nfs_commit_list(struct inode *inode, struct list_head *head, int how,
 		struct nfs_commit_info *cinfo)
 {
 	struct nfs_commit_data	*data;
-	struct nfsd_file *localio;
+	struct nfsd_file *localio = NULL;
 	unsigned short task_flags = 0;
 
 	/* another commit raced with us */
@@ -1782,9 +1782,12 @@ nfs_commit_list(struct inode *inode, struct list_head *head, int how,
 	if (NFS_SERVER(inode)->nfs_client->cl_minorversion)
 		task_flags = RPC_TASK_MOVEABLE;
 
-	localio = nfs_local_open_fh(NFS_SERVER(inode)->nfs_client, data->cred,
-				    data->args.fh, &data->context->nfl,
-				    data->context->mode);
+	/* LOCALIO does not assert the label */
+	if (NFS_SERVER(inode)->gss3_label == RPC_GSS3_LABEL_NONE)
+		localio = nfs_local_open_fh(NFS_SERVER(inode)->nfs_client,
+					    data->cred, data->args.fh,
+					    &data->context->nfl,
+					    data->context->mode);
 	return nfs_initiate_commit(NFS_CLIENT(inode), data, NFS_PROTO(inode),
 				   data->mds_ops, how,
 				   RPC_TASK_CRED_NOREF | task_flags, localio);
diff --git a/include/linux/nfs_fs.h b/include/linux/nfs_fs.h
index d2c716322c6f..92534110416f 100644
--- a/include/linux/nfs_fs.h
+++ b/include/linux/nfs_fs.h
@@ -26,6 +26,7 @@
 #include <linux/refcount.h>
 #include <linux/rwsem.h>
 #include <linux/wait.h>
+#include <linux/security.h>
 
 #include <linux/sunrpc/debug.h>
 #include <linux/sunrpc/auth.h>
@@ -63,6 +64,7 @@ struct nfs_access_entry {
 	kuid_t			fsuid;
 	kgid_t			fsgid;
 	struct group_info	*group_info;
+	struct lsm_prop		lsmprop;	/* with RPCSEC_GSSv3 labels */
 	u64			timestamp;
 	__u32			mask;
 	struct rcu_head		rcu_head;
diff --git a/include/linux/nfs_fs_sb.h b/include/linux/nfs_fs_sb.h
index 6e1b0332f2de..f5cd809211fd 100644
--- a/include/linux/nfs_fs_sb.h
+++ b/include/linux/nfs_fs_sb.h
@@ -181,6 +181,7 @@ struct nfs_server {
 #define NFS_AUTOMOUNT_INHERIT_WSIZE	0x0004
 
 	unsigned int		caps;		/* server capabilities */
+	enum rpc_gss3_label	gss3_label;	/* RPCSEC_GSSv3 label assertions */
 	__u64			fattr_valid;	/* Valid attributes */
 	unsigned int		rsize;		/* read size */
 	unsigned int		rpages;		/* read size (in pages) */
-- 
2.56.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561986;
	b=XFoKEMUPj78Oox6dg1eiriff0UrB1/QsQLhRKuyZU0rO3t5qXAJ4gpk3xRUxsVr2WXBS
	 wt4l2dxNJRYxOBowdw2z57qyrXT6ftM67Dc3JWoNKbrGYR9VYf6ucLlNWmaUBLQ26L8/f
	 vCFJ625XLOgbfEorRZ+ZOTNPlfe2xKv8RtmLDmLRPQCZyx0hrL7M9w0Q/x/QoljPY458r
	 uK75bQsQNsw2FTGuwINABKU6Xto8JKzlpc70G192O/fH5SAZkX8AvCnGKBf3PuHIbu3D8
	 PxmtwZtOq7SFchC3pYTCcOO0BVim9h3/UTsSqKsjWNh9StPYjMfbAGHmWbyK8DSa0eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a83NzD4YRGS+hUXU6942DVtxLVoS8win2qwAgtk3rpQ=;
	b=1V9BhRkPLpkVrN8AJnkdlUuHAHY7U1+u4ds1t+02+zfkshNbPXZyUEbzoMWBzcLCPBV7
	 2Ul7dn1RsnY8ZHJpi8ZM/hjlJtVY7hEs1hgPJbxJpdT21QMZhbUWgJ6Je5wx3zGvbINjI
	 k8huMUW4pZATDtbkb0JfytnJqF1fIjC3/Q0RbIOxWzrahFzIUtGU+JdaUc9yNl8Sw1YFP
	 TJqE4VKE4bUOURp26QtJOuIXsxhD0rsLfP2bY2nxryv4vJfwoS5hsKv0fEslbCqvHXrlr
	 5tDfqFTM/VAeRVzj/Kzo4ukIiir4zDBIwJIwf+Wayhp5se2vxVeIYEV3hOI8FVS1YKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CvrJ7He9;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B162606A31F
	for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 16:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B162606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CvrJ7He9
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bbeab7f0c3so2554973a91.1
        for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 08:33:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798561986; x=1799166786; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a83NzD4YRGS+hUXU6942DVtxLVoS8win2qwAgtk3rpQ=;
        b=CvrJ7He9JD1V6IBuJmrtnzopeotRx7qIZpzBa/KvpZ1fqGWDFwTNSdAUwNnu37Nv00
         mSZLZsQfufUe5ntIx9nUA978jxwltxnZSIxXxeDPZ7MOm1yFVj7kjdzupUE1DYBUFNjg
         GMetPjkZArl0DWh3jMWMC/UDur3gjeR17Z6yWBMK5u3eSaWBlu+bRdYxHIvMP4ejq5IL
         vrRxpCg2soVSPJCwu1W1PNguhHGsw+aaxmjYpRP6UiY1F5W/7fvgoi5lIEldoEVxt8mr
         +IajJQaZe8afDNGPV3wM8JMh48yWEZ1Nhw0kADpm1Uni5AQDA1xiUXYCPEanQWx/D12Z
         Qfuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561986; x=1799166786;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a83NzD4YRGS+hUXU6942DVtxLVoS8win2qwAgtk3rpQ=;
        b=he9gD3NwshPd5iMtrrbjW6ufays0+koCSvShGXHbgnaeop7BtwWdOWIOtsAvt+YYbo
         +hIv+S8YhgU2dz906InBv8s8ps1apQlYIUG2F1/LT3dFpDQGobGXRbrmVgC95Fx7gWNz
         tKYvPPlwId26yd5BrejjmYvXaPWfpaDKV00j45X6tBhoIrZ50+g4KAruNy1+4cl/SeIc
         m5dPQFy6AqHa0LrulyI3/YFTR3+Ar4ENb2TFd3U2W3COUw1ZRxo2qmeArApHDzldeBLa
         klVMC8GBAGGiW3F6ulJM5a6Ak1QQxtUZcaM4HmL/v3t5DRwbqUgaqvwTBsnIM5YO6cw8
         P1DA==
X-Gm-Message-State: AB4q+uEcM0WBy3bygkqTyZNE6nVN+rUpkxU45h1SjZlDZ1I6aXggGosD
	NGE5im8JoucrLsxz4R2wwsy2ksZvPXBiwE8+sml7l8aB0abJmAFLgMiCUGsBjVSO
X-Gm-Gg: AZFdTZdoNc6q+p6ZHOI1cnz+TW1kqvRsaGUHF06intJ/EWPBbfqMBrRGzu7C2b9xRa8
	8yu9z+b8uMWVxocUGl9UMbtHi4YQxfhebZxFgcgqqh/D72D0i8h4tffF4Q1yLOXzzXxXmXfckI/
	FWnKK3aAhzyjtxzF13uoi9j/RLmuxlB1W5CKaKNn2fo2vyrgGer/7zWE0uzZ/SoEqLfxsyD16rd
	CWSg4PCj56GXOtl6QjqNWni24Xi4nyy2DstX0RfFqQlfT7sUvTsKgW5mkykxNwNBXo/2muK76OT
	2m2T6Sr0sC1RfQDPGngL5nKqDkXsBiYCTgkBwunpskQJZtfK47+JDf5qOeu85QKraToBrf5m6oj
	7OjrIegHuQD2VMrvk1n8Ifb/h1d7bynvbz1b+INSiHlytz4gycWpI2Rw8V15eT67E1Mfy8B7ZxW
	S/pqdNiX+ek0DUA6f1npgrIxdEzxyCFQ9cgUa5+iVHFn1w9an7DnDDb6/iWSwxy4NhNz+P8aX4z
	SELlZrispLEDm6UqgmxfCiAOcIzAv5Vy1VTC2YPiH0cDGP5Vr15J7gR7cFPEXGbwtUHXwUvLbox
	9Lsbx9Crek1M5nC3YtErQYXl2nYT/f1tQ07sn/p8x1mxhDAxtujekVG+chXxk55C5aZs00+8Ykk
	unX4w7ZMzMbOEeyZ41HOJjYnk1/Tq7qi5OJOMeEGL5ZPiftGxJENjZheA+ByaZxaZQ1zQBGAKI+
	NeZ4xfC8c7n8ahWAwr7RBt
X-Received: by 2002:a17:90b:2e8d:b0:3bb:9c32:1b1a with SMTP id 98e67ed59e1d1-3bbbb443932mr12137818a91.12.1798561985343;
        Tue, 29 Dec 2026 08:33:05 -0800 (PST)
Received: from fedora (n49-177-87-40.rdl1.qld.optusnet.com.au. [49.177.87.40])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm5184322a91.7.2026.12.29.08.33.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:33:05 -0800 (PST)
From: Ronnie Sahlberg <ronniesahlberg@gmail.com>
To: linux-nfs@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	selinux@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 07/14] SUNRPC: RPCSEC_GSSv3 multi-principal authentication
Date: Wed, 30 Dec 2026 02:32:15 +1000
Message-ID: <20261229163222.2650404-8-ronniesahlberg@gmail.com>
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

A label is only worth believing if a trusted client host vouches for it.
With multi-principal authentication (RFC 7861, Section 2.7.1.1) the
client makes the RPCSEC_GSS_CREATE on the host's context, and includes
the handle of the user's context and a MIC made with it. The resulting
child acts as the user.

Support this, and add label policy 2: accept a label only from a host
listed in the new gss3_trusted_hosts module parameter, and only if that
host's entry allows the label. Entries are "principal[=label]" glob
patterns.

The principal is matched as the GSS daemon reports it. rpc.svcgssd does
not report principals without an instance, such as Active Directory
machine accounts, and leaves out the realm of others, so trusting hosts
needs gss-proxy.

Signed-off-by: Ronnie Sahlberg <ronniesahlberg@gmail.com>
---
 .../admin-guide/kernel-parameters.txt         |  16 +
 net/sunrpc/Kconfig                            |   9 +-
 net/sunrpc/auth_gss/svcauth_gss.c             | 309 ++++++++++++++++--
 3 files changed, 297 insertions(+), 37 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index d8ceb665acdb..3bc798148b98 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -630,12 +630,28 @@ Kernel parameters
 			the LSM subject its request is made for.
 			Format: <int>
 			0: refuse every label assertion (the default).
+			2: believe a label only with multi-principal
+			   authentication, from a client host listed in
+			   auth_rpcgss.gss3_trusted_hosts.
 			1: believe a label asserted by anyone. Any user who
 			   can get a Kerberos ticket can then claim any
 			   label, so it is for testing only: it needs
 			   CONFIG_SUNRPC_GSS3_LABEL_TESTING and can only be
 			   set at boot or when the module loads.
 
+	auth_rpcgss.gss3_trusted_hosts=
+			[NFS] The client hosts the NFS server trusts to
+			assert RPCSEC_GSSv3 labels, with
+			auth_rpcgss.gss3_label_policy=2.
+			Format: "<principal>[=<label>] ...", separated by
+			spaces or ';', each a glob(7) pattern matched
+			against the host's Kerberos principal (name@REALM)
+			and the label it asserts. Without "=<label>" the
+			host may assert any label. Principals are only
+			reported as name@REALM by gss-proxy, not by
+			rpc.svcgssd.
+			Example: "WEB?$@EXAMPLE.COM=*:*:httpd_t:*"
+
 	bdev_allow_write_mounted=
 			Format: <bool>
 			Control the ability to open a mounted block device
diff --git a/net/sunrpc/Kconfig b/net/sunrpc/Kconfig
index fe011d1cde4d..95e2f2f887f8 100644
--- a/net/sunrpc/Kconfig
+++ b/net/sunrpc/Kconfig
@@ -6,16 +6,19 @@ config SUNRPC
 config SUNRPC_GSS
 	tristate
 	select OID_REGISTRY
+	select GLOB
 	depends on MULTIUSER
 
 config SUNRPC_GSS3_LABEL_TESTING
 	bool "RPCSEC_GSSv3: let any user assert any label (testing only)"
 	depends on SUNRPC_GSS
 	help
-	  An NFS server refuses RPCSEC_GSSv3 label assertions unless the
-	  auth_rpcgss module parameter gss3_label_policy says otherwise.
+	  An NFS server believes an RPCSEC_GSSv3 label assertion, and acts
+	  as the LSM subject it names, only from a client host trusted to
+	  enforce labels (the auth_rpcgss module parameters
+	  gss3_label_policy=2 and gss3_trusted_hosts).
 
-	  Say Y to allow gss3_label_policy=1, which believes a label
+	  Say Y to also allow gss3_label_policy=1, which believes a label
 	  asserted on any established context. Any user who can get a
 	  Kerberos ticket can then claim any label, so mandatory access
 	  control on the server is meaningless: it is for testing clients
diff --git a/net/sunrpc/auth_gss/svcauth_gss.c b/net/sunrpc/auth_gss/svcauth_gss.c
index 418bbfffa20a..7799ce23914f 100644
--- a/net/sunrpc/auth_gss/svcauth_gss.c
+++ b/net/sunrpc/auth_gss/svcauth_gss.c
@@ -44,6 +44,7 @@
 #include <linux/pagemap.h>
 #include <linux/user_namespace.h>
 #include <kunit/visibility.h>
+#include <linux/glob.h>
 #include <linux/security.h>
 
 #include <linux/sunrpc/auth_gss.h>
@@ -380,6 +381,11 @@ struct gss_svc_seq_data {
  * GSS context of the parent it was created from. It holds a reference
  * on the parent, and it stops working when the parent is destroyed or
  * expires.
+ *
+ * A child made with multi-principal authentication (RFC 7861, Section
+ * 2.7.1.1) has a host context as its parent and authenticates the user
+ * of a second, "inner", context: it takes the inner context's
+ * credential, holds a reference on it too, and dies with either.
  */
 struct rsc {
 	struct cache_head	h;
@@ -388,6 +394,7 @@ struct rsc {
 	struct gss_svc_seq_data	seqdata;
 	struct gss_ctx		*mechctx;	/* the parent's, for a child */
 	struct rsc		*parent;	/* NULL unless a v3 child */
+	struct rsc		*inner;		/* multi-principal child only */
 	atomic_t		nchildren;	/* for a parent: children alive */
 	bool			gss3;		/* set up with version 3 */
 	struct rcu_head		rcu_head;
@@ -401,6 +408,10 @@ static void rsc_put(struct kref *ref);
 /* Drop what an rsc owns: a child does not own its mechctx. */
 static void rsc_release_ctx(struct rsc *rsci)
 {
+	if (rsci->inner) {
+		kref_put(&rsci->inner->h.ref, rsc_put);
+		rsci->inner = NULL;
+	}
 	if (rsci->parent) {
 		rsci->mechctx = NULL;
 		atomic_dec(&rsci->parent->nchildren);
@@ -462,6 +473,7 @@ rsc_init(struct cache_head *cnew, struct cache_head *ctmp)
 	tmp->handle.data = NULL;
 	new->mechctx = NULL;
 	new->parent = NULL;
+	new->inner = NULL;
 	atomic_set(&new->nchildren, 0);
 	new->gss3 = false;
 	init_svc_cred(&new->cred);
@@ -477,6 +489,8 @@ update_rsc(struct cache_head *cnew, struct cache_head *ctmp)
 	tmp->mechctx = NULL;
 	new->parent = tmp->parent;
 	tmp->parent = NULL;
+	new->inner = tmp->inner;
+	tmp->inner = NULL;
 	new->gss3 = tmp->gss3;
 	memset(&new->seqdata, 0, sizeof(new->seqdata));
 	spin_lock_init(&new->seqdata.sd_lock);
@@ -660,6 +674,13 @@ static struct rsc *rsc_update(struct cache_detail *cd, struct rsc *new, struct r
 }
 
 
+/* Has @rsci, if there is one, been destroyed or has it expired? */
+static bool rsc_gone(struct cache_detail *cd, struct rsc *rsci)
+{
+	return rsci && (test_bit(CACHE_CLEANED, &rsci->h.flags) ||
+			cache_is_expired(cd, &rsci->h));
+}
+
 static struct rsc *
 gss_svc_searchbyctx(struct cache_detail *cd, struct xdr_netobj *handle)
 {
@@ -675,10 +696,8 @@ gss_svc_searchbyctx(struct cache_detail *cd, struct xdr_netobj *handle)
 		return NULL;
 	if (cache_check(cd, &found->h, NULL))
 		return NULL;
-	/* RFC 7861: a child handle dies with its parent. */
-	if (found->parent &&
-	    (test_bit(CACHE_CLEANED, &found->parent->h.flags) ||
-	     cache_is_expired(cd, &found->parent->h))) {
+	/* RFC 7861: a child handle dies with its parent (and inner) context. */
+	if (rsc_gone(cd, found->parent) || rsc_gone(cd, found->inner)) {
 		sunrpc_cache_unhash(cd, &found->h);
 		cache_put(&found->h, cd);
 		return NULL;
@@ -1753,15 +1772,36 @@ EXPORT_SYMBOL_IF_KUNIT(svcauth_gss_decode_credbody);
  * carry that label to the upper layer protocol in svc_cred, so that it
  * can act as that subject ("Full Mode" Labeled NFS).
  *
- * Whether to believe a client's label is server policy:
+ * A label is only worth believing from a client host that is trusted
+ * to enforce it: the user cannot be the one to say which subject the
+ * user is. With multi-principal authentication (RFC 7861, Section
+ * 2.7.1.1) the client host makes the request on its own context, and
+ * proves the user's part with a MIC made with the user's context. The
+ * child then acts as the user, with the label the host asserted.
+ *
+ * Whether to believe a label is server policy:
  *   0: refuse every label assertion (the default)
  *   1: accept a label from any established context. Any user who can
  *      get a ticket can then claim any label, so this is for testing
  *      only: it needs CONFIG_SUNRPC_GSS3_LABEL_TESTING, and can only be
  *      set when the module loads.
+ *   2: accept a label only with multi-principal authentication, from a
+ *      host in gss3_trusted_hosts, and only a label that host's entry
+ *      allows.
+ *
+ * gss3_trusted_hosts lists the host principals trusted to authenticate
+ * users with multi-principal authentication, separated by spaces or
+ * ';'. An entry is "principal[=label]", each a glob(7) pattern: for
+ * example "WEB?$@EXAMPLE.COM=*:*:httpd_t:*" or "DB1$@EXAMPLE.COM".
+ * Without "=label" the host may assert any label. A principal is
+ * matched as the server's GSS daemon reports it: gss-proxy reports the
+ * full name@REALM. Legacy rpc.svcgssd reports a host-based principal as
+ * service@hostname, without the realm, and one with no instance, such
+ * as "DB1$@EXAMPLE.COM", not at all, so it cannot be trusted there.
  */
 #define GSS3_LABEL_POLICY_REFUSE	0
 #define GSS3_LABEL_POLICY_ANY		1
+#define GSS3_LABEL_POLICY_TRUSTED	2
 
 static unsigned int gss3_label_policy;
 /* Set once the module has loaded: policy 1 can no longer be chosen */
@@ -1778,6 +1818,7 @@ static int gss3_label_policy_set(const char *val,
 		return ret;
 	switch (policy) {
 	case GSS3_LABEL_POLICY_REFUSE:
+	case GSS3_LABEL_POLICY_TRUSTED:
 		break;
 	case GSS3_LABEL_POLICY_ANY:
 		if (!IS_ENABLED(CONFIG_SUNRPC_GSS3_LABEL_TESTING))
@@ -1805,9 +1846,16 @@ module_param_cb(gss3_label_policy, &gss3_label_policy_ops,
 #define GSS3_LABEL_POLICY_1_DESC ""
 #endif
 MODULE_PARM_DESC(gss3_label_policy,
-		 "RPCSEC_GSSv3 label assertions: 0 refuse"
+		 "RPCSEC_GSSv3 label assertions: 0 refuse, 2 accept from gss3_trusted_hosts"
 		 GSS3_LABEL_POLICY_1_DESC);
 
+#define GSS3_TRUSTED_HOSTS_LEN	1024
+static char gss3_trusted_hosts[GSS3_TRUSTED_HOSTS_LEN];
+module_param_string(gss3_trusted_hosts, gss3_trusted_hosts,
+		    sizeof(gss3_trusted_hosts), 0644);
+MODULE_PARM_DESC(gss3_trusted_hosts,
+		 "RPCSEC_GSSv3 hosts trusted to assert labels: \"principal[=label] ...\", glob patterns");
+
 /* The same bound as NFSv4.2 puts on a sec_label attribute */
 #define GSS3_MAX_LABEL_LEN	2048
 #define GSS3_MAX_ASSERTIONS	16
@@ -1829,6 +1877,123 @@ struct gss3_label {
 	void	*data;
 };
 
+/* The name a context authenticates, as matched in gss3_trusted_hosts */
+static const char *gss3_principal(const struct rsc *rsci)
+{
+	if (rsci->cred.cr_raw_principal)
+		return rsci->cred.cr_raw_principal;
+	return rsci->cred.cr_principal;
+}
+
+/*
+ * Is @host in gss3_trusted_hosts? With a @label, is the host also
+ * allowed to assert it? A NUL-terminated copy of @label is needed for
+ * glob_match(), so labels are matched as strings, and a label with an
+ * embedded NUL never matches.
+ */
+static bool gss3_host_trusted(const struct rsc *host,
+			      const struct gss3_label *label)
+{
+	const char *principal = gss3_principal(host);
+	char *hosts, *cur, *entry, *pattern, *str = NULL;
+	bool found = false;
+
+	if (!principal)
+		return false;
+	if (label) {
+		if (memchr(label->data, '\0', label->len))
+			return false;
+		str = kmemdup_nul(label->data, label->len, GFP_KERNEL);
+		if (!str)
+			return false;
+	}
+
+	kernel_param_lock(THIS_MODULE);
+	hosts = kstrdup(gss3_trusted_hosts, GFP_KERNEL);
+	kernel_param_unlock(THIS_MODULE);
+	if (!hosts)
+		goto out;
+
+	cur = hosts;
+	while ((entry = strsep(&cur, " \t\n;")) != NULL) {
+		if (!*entry)
+			continue;
+		pattern = strchr(entry, '=');
+		if (pattern)
+			*pattern++ = '\0';
+		if (!glob_match(entry, principal))
+			continue;
+		if (!str || !pattern || glob_match(pattern, str)) {
+			found = true;
+			break;
+		}
+	}
+	kfree(hosts);
+out:
+	kfree(str);
+	return found;
+}
+
+/*
+ * RFC 7861, Section 2.7.1.1: rgmp_rpcheader_mic is a MIC, made with the
+ * inner context, over the Call's header from the XID through the
+ * credential. The header was saved with the message type changed to
+ * REPLY, for the Reply's verifier, so change it back while checking.
+ */
+static bool gss3_verify_header_mic(struct svc_rqst *rqstp,
+				   struct gss_ctx *ctx, void *mic, u32 len)
+{
+	struct gss_svc_data *gsd = rqstp->rq_auth_data;
+	struct xdr_netobj token = { .len = len, .data = mic };
+	struct xdr_buf buf;
+	struct kvec iov;
+	u32 maj_stat;
+
+	gsd->gsd_rpchdr[1] = rpc_call;
+	iov.iov_base = gsd->gsd_rpchdr;
+	iov.iov_len = gsd->gsd_rpchdr_len;
+	xdr_buf_from_iov(&iov, &buf);
+	maj_stat = gss_verify_mic(ctx, &buf, &token);
+	gsd->gsd_rpchdr[1] = rpc_reply;
+	if (maj_stat != GSS_S_COMPLETE) {
+		trace_rpcgss_svc_mic(rqstp, maj_stat);
+		return false;
+	}
+	return true;
+}
+
+/*
+ * The Reply's rcr_mp_auth: the inner handle, and a MIC made with the
+ * inner context over the Reply header of Section 2.3, which is the
+ * Call's header with the message type changed to REPLY.
+ */
+static bool gss3_encode_mp_auth(struct svc_rqst *rqstp, struct rsc *inner)
+{
+	struct gss_svc_data *gsd = rqstp->rq_auth_data;
+	struct xdr_stream *res = &rqstp->rq_res_stream;
+	struct xdr_netobj checksum;
+	struct xdr_buf buf;
+	struct kvec iov;
+	u32 maj_stat;
+
+	iov.iov_base = gsd->gsd_rpchdr;
+	iov.iov_len = gsd->gsd_rpchdr_len;
+	xdr_buf_from_iov(&iov, &buf);
+	checksum.data = gsd->gsd_scratch;
+	maj_stat = gss_get_mic(inner->mechctx, &buf, &checksum);
+	if (maj_stat != GSS_S_COMPLETE) {
+		trace_rpcgss_svc_get_mic(rqstp, maj_stat);
+		return false;
+	}
+
+	if (xdr_stream_encode_bool(res, true) < 0)
+		return false;
+	if (xdr_stream_encode_opaque(res, inner->handle.data,
+				     inner->handle.len) < 0)
+		return false;
+	return xdr_stream_encode_opaque(res, checksum.data, checksum.len) >= 0;
+}
+
 static int gss3_copy_cred(struct svc_cred *dst, const struct svc_cred *src)
 {
 	dst->cr_uid = src->cr_uid;
@@ -1852,9 +2017,11 @@ static int gss3_copy_cred(struct svc_cred *dst, const struct svc_cred *src)
 /*
  * Make a child of @parent for the subject @secid, and return its
  * handle in @handle, which has room for GSS3_CHILD_HANDLE_LEN bytes.
+ * With an @inner context the child acts as the user @inner
+ * authenticates, rather than as the principal of @parent.
  */
 static int gss3_create_child(struct cache_detail *cd, struct rsc *parent,
-			     u32 secid, u8 *handle)
+			     struct rsc *inner, u32 secid, u8 *handle)
 {
 	struct rsc rsci, *rscp = NULL;
 	u64 counter;
@@ -1881,10 +2048,16 @@ static int gss3_create_child(struct cache_detail *cd, struct rsc *parent,
 	rscp = rsc_lookup(cd, &rsci);
 	if (!rscp)
 		goto out;
-	if (gss3_copy_cred(&rsci.cred, &parent->cred))
+	if (gss3_copy_cred(&rsci.cred, inner ? &inner->cred : &parent->cred))
 		goto out;
 	rsci.cred.cr_label_secid = secid;
 	rsci.h.expiry_time = parent->h.expiry_time;
+	if (inner) {
+		cache_get(&inner->h);
+		rsci.inner = inner;
+		if (inner->h.expiry_time < rsci.h.expiry_time)
+			rsci.h.expiry_time = inner->h.expiry_time;
+	}
 
 	rscp = rsc_update(cd, &rsci, rscp);
 	status = 0;
@@ -1934,14 +2107,28 @@ static bool gss3_encode_label(struct xdr_stream *xdr,
 	return xdr_stream_encode_opaque(xdr, label->data, label->len) >= 0;
 }
 
-/* Turn an asserted label into an LSM secid, or return false. */
-static bool gss3_accept_label(const struct gss3_label *label, u32 *secid)
+/*
+ * Turn a label asserted on @parent into an LSM secid, or return false.
+ * @inner is the user's context with multi-principal authentication,
+ * where @parent is the client host's, and NULL without it.
+ */
+static bool gss3_accept_label(const struct gss3_label *label,
+			      const struct rsc *parent, const struct rsc *inner,
+			      u32 *secid)
 {
 	char *ctx;
 	int err;
 
-	if (READ_ONCE(gss3_label_policy) != GSS3_LABEL_POLICY_ANY)
+	switch (READ_ONCE(gss3_label_policy)) {
+	case GSS3_LABEL_POLICY_ANY:
+		break;
+	case GSS3_LABEL_POLICY_TRUSTED:
+		if (!inner || !gss3_host_trusted(parent, label))
+			return false;
+		break;
+	default:
 		return false;
+	}
 	if (label->lfs != GSS3_LFS_LINUX || !label->len)
 		return false;
 	/* Smack ignores the length: pass a terminated copy, and refuse embedded NULs */
@@ -1980,30 +2167,44 @@ static bool gss3_accept_label(const struct gss3_label *label, u32 *secid)
  *		opaque       rau_ext<>;
  *	};
  *
- * Multi-principal authentication is not supported yet. Channel binding
- * is not supported, which the server shows by leaving it out of the
- * result. At most one label may be asserted, and other assertions, such
- * as structured privileges, are refused.
+ * Channel binding is not supported, which the server shows by leaving
+ * it out of the result. At most one label may be asserted, and other
+ * assertions, such as structured privileges, are refused.
  */
 static enum svc_auth_status
-svcauth_gss3_proc_create(struct svc_rqst *rqstp, struct rsc *parent)
+svcauth_gss3_proc_create(struct svc_rqst *rqstp, struct rsc *parent,
+			 struct rpc_gss_wire_cred *gc)
 {
 	struct sunrpc_net *sn = net_generic(SVC_NET(rqstp), sunrpc_net_id);
 	struct xdr_stream *xdr = &rqstp->rq_arg_stream;
 	struct xdr_stream *res = &rqstp->rq_res_stream;
 	struct gss3_label label = { };
 	u8 handle[GSS3_CHILD_HANDLE_LEN];
+	struct xdr_netobj inner_handle = { };
+	struct rsc *inner = NULL;
+	enum svc_auth_status ret;
 	bool have_label = false;
+	bool have_mp;
 	u32 present, count, atype, i;
+	void *opaque, *mic = NULL;
+	ssize_t mic_len = 0, len;
 	u32 secid = 0;
-	void *opaque;
 
 	/* rca_mp_auth */
 	if (xdr_stream_decode_bool(xdr, &present) < 0)
 		return SVC_GARBAGE;
-	if (present) {
-		rqstp->rq_auth_stat = rpcsec_gsserr_inner_credproblem;
-		return SVC_DENIED;
+	have_mp = present;
+	if (have_mp) {
+		len = xdr_stream_decode_opaque_inline(xdr, &opaque,
+						      RPC_MAX_AUTH_SIZE);
+		if (len < 0)
+			return SVC_GARBAGE;
+		inner_handle.data = opaque;
+		inner_handle.len = len;
+		mic_len = xdr_stream_decode_opaque_inline(xdr, &mic,
+							  RPC_MAX_AUTH_SIZE);
+		if (mic_len < 0)
+			return SVC_GARBAGE;
 	}
 
 	/* rca_chan_bind_mic: ignored, so left out of the result */
@@ -2037,31 +2238,70 @@ svcauth_gss3_proc_create(struct svc_rqst *rqstp, struct rsc *parent)
 		}
 	}
 
-	if (have_label && !gss3_accept_label(&label, &secid)) {
+	/* RFC 7861, 2.7.1.1: privacy, a trusted parent, and proof of the inner context */
+	if (have_mp) {
+		if (gc->gc_svc != RPC_GSS_SVC_PRIVACY) {
+			rqstp->rq_auth_stat = rpc_autherr_tooweak;
+			return SVC_DENIED;
+		}
+		if (READ_ONCE(gss3_label_policy) != GSS3_LABEL_POLICY_ANY &&
+		    !gss3_host_trusted(parent, NULL)) {
+			rqstp->rq_auth_stat = rpcsec_gsserr_credproblem;
+			return SVC_DENIED;
+		}
+		/* An empty inner handle names no context at all */
+		if (inner_handle.len)
+			inner = gss_svc_searchbyctx(sn->rsc_cache,
+						    &inner_handle);
+		if (!inner) {
+			rqstp->rq_auth_stat = rpcsec_gsserr_inner_credproblem;
+			return SVC_DENIED;
+		}
+		/* A v3 context of its own (RFC 7861, Section 2.2) */
+		if (inner == parent || inner->parent || !READ_ONCE(inner->gss3) ||
+		    !gss3_verify_header_mic(rqstp, inner->mechctx, mic, mic_len)) {
+			rqstp->rq_auth_stat = rpcsec_gsserr_inner_credproblem;
+			ret = SVC_DENIED;
+			goto out;
+		}
+	}
+
+	if (have_label && !gss3_accept_label(&label, parent, inner, &secid)) {
 		rqstp->rq_auth_stat = rpcsec_gsserr_label_problem;
-		return SVC_DENIED;
+		ret = SVC_DENIED;
+		goto out;
 	}
 
-	if (gss3_create_child(sn->rsc_cache, parent, secid, handle)) {
+	if (gss3_create_child(sn->rsc_cache, parent, inner, secid, handle)) {
 		rqstp->rq_auth_stat = rpc_autherr_failed;
-		return SVC_DENIED;
+		ret = SVC_DENIED;
+		goto out;
 	}
 
+	ret = SVC_GARBAGE;
 	if (xdr_stream_encode_opaque(res, handle, sizeof(handle)) < 0)
-		return SVC_GARBAGE;
-	if (xdr_stream_encode_bool(res, false) < 0)	/* rcr_mp_auth */
-		return SVC_GARBAGE;
+		goto out;
+	if (inner) {
+		if (!gss3_encode_mp_auth(rqstp, inner))
+			goto out;
+	} else if (xdr_stream_encode_bool(res, false) < 0) {	/* rcr_mp_auth */
+		goto out;
+	}
 	if (xdr_stream_encode_bool(res, false) < 0)	/* rcr_chan_bind_mic */
-		return SVC_GARBAGE;
+		goto out;
 	if (xdr_stream_encode_u32(res, have_label ? 1 : 0) < 0)
-		return SVC_GARBAGE;
+		goto out;
 	if (have_label) {
 		if (xdr_stream_encode_u32(res, RGSS3_ASSERTION_LABEL) < 0)
-			return SVC_GARBAGE;
+			goto out;
 		if (!gss3_encode_label(res, &label))
-			return SVC_GARBAGE;
+			goto out;
 	}
-	return SVC_COMPLETE;
+	ret = SVC_COMPLETE;
+out:
+	if (inner)
+		cache_put(&inner->h, sn->rsc_cache);
+	return ret;
 }
 
 /*
@@ -2106,7 +2346,8 @@ svcauth_gss3_proc_list(struct svc_rqst *rqstp)
 			return SVC_GARBAGE;
 		switch (itype) {
 		case RGSS3_ASSERTION_LABEL:
-			if (READ_ONCE(gss3_label_policy) != GSS3_LABEL_POLICY_ANY) {
+			if (READ_ONCE(gss3_label_policy) != GSS3_LABEL_POLICY_ANY &&
+			    READ_ONCE(gss3_label_policy) != GSS3_LABEL_POLICY_TRUSTED) {
 				if (xdr_stream_encode_u32(res, 0) < 0)
 					return SVC_GARBAGE;
 				break;
@@ -2175,7 +2416,7 @@ svcauth_gss3_proc_control(struct svc_rqst *rqstp, struct rsc *rsci,
 
 	rqstp->rq_auth_stat = rpc_auth_ok;
 	if (gc->gc_proc == RPC_GSS_PROC_CREATE)
-		return svcauth_gss3_proc_create(rqstp, rsci);
+		return svcauth_gss3_proc_create(rqstp, rsci, gc);
 	return svcauth_gss3_proc_list(rqstp);
 }
 
-- 
2.56.0


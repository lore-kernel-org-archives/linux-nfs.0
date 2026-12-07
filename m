Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612482;
	b=ejRRV6ZaYFxrXWjJZ9nSfQILqImBfciEj+tRezCWpjLovzyi/0M3qFGY0NFe7Ze+m06E
	 lZO9dTgOJCnYhJmhYz7jmGJ3HLy8N4mWoe6XhVtugjS/OXinShiEA3/XnlvnBUC12E6Gl
	 ruRCtg4ToVQh3u1yFBGIK1E0N9zm6+lSnRJgbr81NQ/C8rOmhXEe4Qn+tJm2rLNVyMM5a
	 abOR5807yTnEoJ7XQm9wGVqqf6OJ1ynvUiipYgargPm8lKZ52q7ti0guhAAVNpVdF5R2T
	 RhA05+0K7uSmfZH0vmAOkZ05OEy4KD2i00VNsK+hCHec8uZWeAlmq8eGp8EPMn9GJ1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612482;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=X24vLoa0A7U+w7L67/tSeiypN0CTgeFgrRMuv6Hmprs=;
	b=NvKROm/qlFX0dEctQxMRTmpINFGZI4cZ6wiq+WqgC3PmDfFNkGtFwyywjtc0Y8KVj3qQ
	 kIRrTSLH+CvTe+T9cUiKDBd78kJ3dQ8dg2ZxLr3uUdxIOR8COnAVAVJDf6M0yth+h1gMU
	 3qN6NvuqUKMIUFbm0gvanAmkp0eoouOMPoky4H+66YoCpJxVvZkvUh2H//naexUxC7VoH
	 WUoI+4IdTK2BaT7CCONP+KGvFX1ZwketrAmp8TsgR+Ew1bh1hTlYTdlwI8S8+tXZZgVlY
	 cUijH7qWjuXHDRCmtaViScQyH6xAOmCa+f0wfwrtjfVuE6NMd4T2y2segiBtaxO9y7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=listout.xyz;
	spf=pass smtp.mailfrom=listout.xyz;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D36E606A31F
	for <linux-nfs@vger.kernel.org>; Mon,  7 Dec 2026 03:01:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D36E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=listout.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=listout.xyz
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jjRgy5XDyzKm4N;
	Mon, 07 Dec 2026 04:01:18 +0100 (CET)
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of listout@listout.xyz designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=listout@listout.xyz
From: Brahmajit Das <listout@listout.xyz>
To: linux-nfs@vger.kernel.org
Cc: Steve Dickson <steved@redhat.com>,
	libtirpc-devel@lists.sourceforge.net
Subject: [PATCH 1/2] Fix symbol versioning when authdes or GSSAPI is disabled
Date: Mon,  7 Dec 2026 08:30:48 +0530
Message-ID: <20261207030049.830974-2-listout@listout.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207030049.830974-1-listout@listout.xyz>
References: <20261207030049.830974-1-listout@listout.xyz>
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
X-Rspamd-Queue-Id: 4jjRgy5XDyzKm4N

The TIRPC_1.3.7 version node unconditionally listed authdes_getucred
and rpc_gss_getcred, which breaks linking with strict version-script
checks on lld --no-undefined-version when those features are
disabled.

This patch generates them via DES_SYMBOLS_137/GSS_SYMBOLS_137 instead.

Signed-off-by: Brahmajit Das <listout@listout.xyz>
---
 configure.ac        | 10 ++++++++--
 src/libtirpc.map.in |  4 ++--
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/configure.ac b/configure.ac
index b0a1d813deed..d143a70fe92e 100644
--- a/configure.ac
+++ b/configure.ac
@@ -112,18 +112,22 @@ AM_CONDITIONAL(SYMVERS, test "x$enable_symvers" = xyes)
 
 # Generate symbol lists for version script
 if test "x$enable_gssapi" = "xyes"; then
-    GSS_SYMBOLS="_svcauth_gss; authgss_create; authgss_create_default; authgss_free_private_data; authgss_get_private_data; authgss_service; gss_log_debug; gss_log_hexdump; gss_log_status; rpc_gss_get_error; rpc_gss_get_mech_info; rpc_gss_get_mechanisms; rpc_gss_get_principal_name; rpc_gss_get_versions; rpc_gss_qop_to_num; rpc_gss_seccreate; rpc_gss_set_callback; rpc_gss_set_defaults; rpc_gss_set_svc_name; rpc_gss_svc_max_data_length;"
+    GSS_SYMBOLS="_svcauth_gss; authgss_create; authgss_create_default; authgss_free_private_data; authgss_get_private_data; authgss_service; gss_log_debug; gss_log_hexdump; gss_log_status; rpc_gss_get_error; rpc_gss_get_mech_info; rpc_gss_get_mechanisms; rpc_gss_get_principal_name; rpc_gss_get_versions; rpc_gss_qop_to_num; rpc_gss_seccreate; rpc_gss_set_callback; rpc_gss_set_defaults; rpc_gss_set_svc_name; rpc_gss_svc_max_data_length; xdr_rpc_gss_cred; xdr_rpc_gss_data; xdr_rpc_gss_init_args; xdr_rpc_gss_init_res;"
 
     GSS_SYMBOLS_031="svcauth_gss_get_principal; svcauth_gss_set_svc_name;"
+    GSS_SYMBOLS_137="rpc_gss_getcred;"
 else
     GSS_SYMBOLS=""
     GSS_SYMBOLS_031=""
+    GSS_SYMBOLS_137=""
 fi
 
 if test "x$enable_authdes" = "xyes"; then
-    DES_SYMBOLS="cbc_crypt; ecb_crypt; xdr_authdes_cred; xdr_authdes_verf; xdr_rpc_gss_cred; xdr_rpc_gss_data; xdr_rpc_gss_init_args; xdr_rpc_gss_init_res;"
+    DES_SYMBOLS="cbc_crypt; ecb_crypt; xdr_authdes_cred; xdr_authdes_verf;"
+    DES_SYMBOLS_137="authdes_getucred;"
 else
     DES_SYMBOLS=""
+    DES_SYMBOLS_137=""
 fi
 
 if test "x$enable_rpcdb" = "xyes"; then
@@ -135,6 +139,8 @@ fi
 AC_SUBST([GSS_SYMBOLS])
 AC_SUBST([GSS_SYMBOLS_031])
 AC_SUBST([DES_SYMBOLS])
+AC_SUBST([GSS_SYMBOLS_137])
+AC_SUBST([DES_SYMBOLS_137])
 AC_SUBST([RPCDB_SYMBOLS])
 
 AC_CANONICAL_BUILD
diff --git a/src/libtirpc.map.in b/src/libtirpc.map.in
index 6c0b9b2e8bac..21d62258c824 100644
--- a/src/libtirpc.map.in
+++ b/src/libtirpc.map.in
@@ -296,8 +296,8 @@ TIRPC_0.3.3 {
 } TIRPC_0.3.2;
 
 TIRPC_1.3.7 {
-    authdes_getucred;
-    rpc_gss_getcred;
+    @DES_SYMBOLS_137@
+    @GSS_SYMBOLS_137@
 } TIRPC_0.3.3;
 
 TIRPC_PRIVATE {
-- 
2.56.1


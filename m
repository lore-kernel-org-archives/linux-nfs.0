Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011616;
	b=ERyZrRinharrIDK6VYNhdhuVPVDy3t6VctCwSw1GntD9HMdzUwTH/2MPwsdyQQzvHw90
	 otPCOnuo6hWSen32eAI2YmC+xJ3BWmBmLgBDJeauYzwkMyX5m9FPr8ztBaTN3lGw/6wCT
	 I6rEFFmgV8IsP0+UT4rWY5NRCpsPfcJCzPDcAnUNsqyTcJZpN/WOpLQ204wvcblKTXK9y
	 44BB/a8YA2TYTq7t8ZtCYRpzulbIEisaagn2zFqqfEEXZiO2UkD6dHPKaSe5UlX3NI5ww
	 TvAHsZlzSqGnp6Wxs/X88Y0aRDACMkyysG9RO5uJEcE6nKLUzUu/jNQAyAP0Qn1Us/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ot1cs9CC3aJYyiPRCOWi6OBulwsRQIk2IuN5f7XkAGM=;
	b=WzN8rOgRPLYwP1LU42jYe5jwdEbvKxd+22kuX9tWt+irpGFfrsMUnQhgYa38A0surYyS
	 FHIuo+bbrzqfXT/PvhHF0RjBbTvAkjICp6n/ESmT0M+Xy8IfoVNNhJhtYyNpPNB6H2/Av
	 Jdn8G2IbBTu6OJ+2kWPk3o9Y4XbDvNYONgqHUv275WolE2vtPLggIKtPCpnoZgM6lziCc
	 QlsAFDEZp3EJuhccSUmVnySL0DwcnovKxRAXiMkFKgx0ShYcQNyTHg5ClcdALoKdZCM9R
	 sTFNujejHUgSutuQ7PwmICpIxZp6PGb5/kUnWmn5IXbL2U91HyzyDs9HzQDSZJ4QUIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pq+RmArU;
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 462D5606A695
	for <linux-nfs@vger.kernel.org>; Fri, 11 Dec 2026 17:53:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 462D5606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pq+RmArU
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b00573377eso7201181fa.1
        for <linux-nfs@vger.kernel.org>; Fri, 11 Dec 2026 09:53:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797011614; x=1797616414; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ot1cs9CC3aJYyiPRCOWi6OBulwsRQIk2IuN5f7XkAGM=;
        b=Pq+RmArU9v6rUtj+2huPk34LMNDxi2yWHABK3Vn65+ZTsYfeC8LXyVeJgrWvJEkCN9
         l8GOSx1jvubC6ksvw9A74ob7JR0yeybqIqdNdJ1xR7PzV+F/VUxAsY2gAOzMu93hE/NG
         /1qxbgzEi6hZ6UiQrw4lENbYik73PtxpYttwVZyC4BidhUFVvTQ/Sbeo4To11j7Jhtp6
         hhEUKxs3p4LoBlN+DZyCeKHm1kokbaPvr+8bLu2edP1vNTqr7BYYIDL024X1w9Q0Trfk
         dTSrrYAGmFsIQ8U7Y++/UED32g3yMgg6fA14DVk8wJNlHLCpCzac0Q/Q9NjfqUYbnnpd
         I13Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011614; x=1797616414;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ot1cs9CC3aJYyiPRCOWi6OBulwsRQIk2IuN5f7XkAGM=;
        b=ckHHUyb9uknhTzK3HXZuBKzRSE5sn8m80NajbVsY1e9UCfmot2fVeMvh1iblwZVeNs
         n9O8o3Z3jl9EGrZQjm/fvaKukHhBFCyqR8YNpvMBvqNorZkZgeNEKtJfDH7GG7W5eCev
         oG4ng83SxOloAbei6RNSftkXVU5ve/ijHVSCpZCQZDFVKYB/Kr1+mLvUisr9e5LDGvLQ
         OKSvjE0a9lx8ZaV9KbfwL01cxOiXhckef3p8MxyT23umcl+00hbDp3m1Hto82iy4PDVr
         h1b2IhkyjYlZ8syX49gp1cw5NjH8JLuGBWSDdcf12SCqwuJQpmS5I1eFBBYFYUZSjThc
         AdLA==
X-Gm-Message-State: AB4q+uGc8G5OzBY2oNbl5Yn3J6XLOndVXTuSOfAivVBdE4sA1mmIRBwF
	W1IA+EwGEAKaAPe39ATQx0M57ZU/mCDpWjDv3iwnfSZFKJQMQSlbkbdh8vFErlcweA2WFgwb
X-Gm-Gg: AZFdTZe8h1eZA3JeXe3DMo50HXOE0A6NaMB9nIhu3TAycuqtNPMDBf6yYbDp7xM+CR1
	IKmkpbJ/G9uQd/QnakIEQWbc1VWcsHmX3fw6N8IpkVZx68Rri4SlVhk1D41KEbvVsp+fqx7OOeo
	XjLxK3K2OgFi4SoXJgltt3qs1UBJvaP0n9igh5TwmWHCMLSs0w8VAu2mUYSIWID2aGRoxyDcFBT
	pe3nrSmvrSiv1rOaWOBwgkiCvlbEGZHo4titj5tayibub6Q5JovDPwYUYVyVgCuKc+fkLLR9O3N
	ZzpnVmvIlMQdrXIb0QHgeCRrjxDOC3LVBND8zpYmj2RRKqmdsm12n/Ko4eOSqEEJWxJraxB3+lN
	p52goMybfqpUBeXe5WDnaWhTaSloT3gu0y6eV+tyVjh5Azfp4tgVSct/eyeEQQcesYFiQce3gTO
	xxwpUwQ/4JD3W1iN5SOHL7mpJq+0Cq6qYgwENhtq95q92IdYttIeFC7Tu0bocCuG7a8qH2G6nTV
	Ckq7F9mtYL7JPM2MTF1ILTXf9kRbAjy3taFDt7EwAdmy7C2QGimFE9FvGkjcjERQ5hNB7EIqKzU
	kVocwqnp0ia/MAe+ZyDbNLd/95Q1kHPwYxSOyoir5K7pwoh1
X-Received: by 2002:a05:651c:50a:b0:3b0:3fac:36d6 with SMTP id 38308e7fff4ca-3b2ad1b9897mr7831851fa.14.1797011614308;
        Fri, 11 Dec 2026 09:53:34 -0800 (PST)
Received: from desktp.localdomain ([46.187.51.126])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b2932d301dsm6579331fa.38.2026.12.11.09.53.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:53:34 -0800 (PST)
From: Lemonlsniket <chernovyaroslav228@gmail.com>
To: libtirpc-devel@lists.sourceforge.net
Cc: linux-nfs@vger.kernel.org,
	Lemonlsniket <chernovyaroslav228@gmail.com>
Subject: [PATCH 3/3] Make TIRPC_1.3.7 symb versions conditional
Date: Fri, 11 Dec 2026 20:53:10 +0300
Message-ID: <20261211175310.490754-4-chernovyaroslav228@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211175310.490754-1-chernovyaroslav228@gmail.com>
References: <20261211175310.490754-1-chernovyaroslav228@gmail.com>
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

authdes_getucred and rpc_gss_getcred belong to AUTH_DES and RPCSEC_GSS respectively, so listing them unconditionaly breaks build with --disable-authdes and/or --disable-gssapi with linker error(symbol not defined)
gate them behind DES_SYMBOLS_137 and GSS_SYMBOLS_137 in configure.ac,same as older symb versions

Signed-off-by: Lemonlsniket <chernovyaroslav228@gmail.com>
---
 configure.ac        | 6 ++++++
 src/Makefile.am     | 2 ++
 src/libtirpc.map.in | 4 ++--
 3 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/configure.ac b/configure.ac
index 83ffc0a..e1a8932 100644
--- a/configure.ac
+++ b/configure.ac
@@ -115,15 +115,19 @@ if test "x$enable_gssapi" = "xyes"; then
     GSS_SYMBOLS="_svcauth_gss; authgss_create; authgss_create_default; authgss_free_private_data; authgss_get_private_data; authgss_service; gss_log_debug; gss_log_hexdump; gss_log_status; rpc_gss_get_error; rpc_gss_get_mech_info; rpc_gss_get_mechanisms; rpc_gss_get_principal_name; rpc_gss_get_versions; rpc_gss_qop_to_num; rpc_gss_seccreate; rpc_gss_set_callback; rpc_gss_set_defaults; rpc_gss_set_svc_name; rpc_gss_svc_max_data_length; xdr_rpc_gss_cred; xdr_rpc_gss_data; xdr_rpc_gss_init_args; xdr_rpc_gss_init_res;"
 
     GSS_SYMBOLS_031="svcauth_gss_get_principal; svcauth_gss_set_svc_name;"
+    GSS_SYMBOLS_137="rpc_gss_getcred;"
 else
     GSS_SYMBOLS=""
     GSS_SYMBOLS_031=""
+    GSS_SYMBOLS_137=""
 fi
 
 if test "x$enable_authdes" = "xyes"; then
     DES_SYMBOLS="cbc_crypt; ecb_crypt; xdr_authdes_cred; xdr_authdes_verf;"
+    DES_SYMBOLS_137="authdes_getucred;"
 else
     DES_SYMBOLS=""
+    DES_SYMBOLS_137=""
 fi
 
 if test "x$enable_rpcdb" = "xyes"; then
@@ -134,7 +138,9 @@ fi
 
 AC_SUBST([GSS_SYMBOLS])
 AC_SUBST([GSS_SYMBOLS_031])
+AC_SUBST([GSS_SYMBOLS_137])
 AC_SUBST([DES_SYMBOLS])
+AC_SUBST([DES_SYMBOLS_137])
 AC_SUBST([RPCDB_SYMBOLS])
 
 AC_CANONICAL_BUILD
diff --git a/src/Makefile.am b/src/Makefile.am
index cfda770..be88999 100644
--- a/src/Makefile.am
+++ b/src/Makefile.am
@@ -23,7 +23,9 @@ libtirpc.map: $(srcdir)/libtirpc.map.in
 	$(AM_V_GEN)$(SED) \
 		-e 's|@GSS_SYMBOLS@|$(GSS_SYMBOLS)|g' \
 		-e 's|@GSS_SYMBOLS_031@|$(GSS_SYMBOLS_031)|g' \
+		-e 's|@GSS_SYMBOLS_137@|$(GSS_SYMBOLS_137)|g' \
 		-e 's|@DES_SYMBOLS@|$(DES_SYMBOLS)|g' \
+		-e 's|@DES_SYMBOLS_137@|$(DES_SYMBOLS_137)|g' \
 		-e 's|@RPCDB_SYMBOLS@|$(RPCDB_SYMBOLS)|g' \
 		< $(srcdir)/libtirpc.map.in > $@ || rm -f $@
 
diff --git a/src/libtirpc.map.in b/src/libtirpc.map.in
index 6c0b9b2..21d6225 100644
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


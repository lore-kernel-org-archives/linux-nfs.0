Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798600794;
	b=HotO2w2v4PJp9zHEIDmI1sV8IAvXqpCHlEwyNBt9FGbmPDW1/0mBNoR9f/VcltAVX194
	 FLyvDGHPVGXYR4fY3J2AoZ507GaIbNFiOtzMEDfcsYQLpeKGfP2E077/57RNAkekMyZpy
	 lX3lbKqPEYKOo/WLhIaDRpixNJlSd4tUXiQpkuN0B5mwzOJ+fUQ79z5PR3GamWhSrrG5n
	 250e+hEtq9vAv90hvQ/DWOyhak5dgH/uGz9oB2W8w3KXfFJymE7mSkLm7Jz9D4z320lng
	 PUVirhXQe2g97JvUWPIVndkZuWnO+wXhPZql4UYl4rS1xbBEczei00fo5AMMw4YEO5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798600794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ogfFa3rqulwwIOr3x8sSuMyPSXMPScZPApWoh++7T9U=;
	b=c9g9fKpp4h+3EWKXeXPpo3ZHtzXLc3WgahVQ6GeJnHRIjZ6KKzNo6EgQ50mataiDe0p7
	 0c4AB/RZnl2SELAlKaJG7i0ORKWmHaFZOm5SX7x0UgETSkz5Js+9xQ3IGDxfRxfLasB0S
	 ORJMzAQ3rMX+DHWCuDMm+q0IWmTkWkhoFD6E6olJej9o8ud0GRIpPvX0Cqy1m1neKn5Ik
	 IjASW6UxKkyV6LzHfcCoTHKyxa+7ppEVl3h/OIDIiBS/53qMSkoTHGEB++JPWPvMEVWnH
	 BkiZJNeGYwwb1d1sC4Xv581C/YLESzuZ4MUroR5JPn2/Hbvlgdj6D3G93hFuVXS6aTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xDgNvE2d;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1682B606A31F
	for <linux-nfs@vger.kernel.org>; Wed, 30 Dec 2026 03:19:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1682B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xDgNvE2d
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso2914424a12.2
        for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 19:19:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798600793; x=1799205593; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ogfFa3rqulwwIOr3x8sSuMyPSXMPScZPApWoh++7T9U=;
        b=xDgNvE2d6iA/I6RIzZ8lKxJJ7eUlfweeuel6setXE3B25IclUqCI5VjGAZFmozMZn9
         HhHybfuzt7QsK5BGyoEjxi03Y+H36kBFeoXbl28zgcT6HrCa6qwI5CyPHa4pT4jnbAZw
         GSa48Fd2y0gQuTog13Go4bMbIHSv56IkzWmfPTT7M1Yl8IqyOx6K382si0HshYIws6ws
         QmYr5HyfSNWJzlS4rhZq2uhwKTshqBDexG2OvxBEA0NtAgjh3DYiClX2xOVSUhkEr36f
         /Lm2/7lKxF73lu7p5zWpqoxZxJ4d2nR0JCk1mB/C++qYlQ80MQ7S68VB7KDxho/zwv9L
         SVBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798600793; x=1799205593;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ogfFa3rqulwwIOr3x8sSuMyPSXMPScZPApWoh++7T9U=;
        b=Scnrnbtxj8GyBeoO2GbbYFgx1q7e/i7wtyL8RJrGJeenxa/phj0Oqrgx2Zej2yYXQ4
         160GK+HHESs/quYqqVUyzAby83Lm747IXIPeaSlgG4fTNjoEc0kWxhCosbShBMehdi+1
         nCjWikt8pvPLNw/Cs3zdUrCbTE0eoYDuPaxsqQeiu8loZ6s2w09Op+pO0v3qKU5nKTNN
         7IqJauZDx86sCC31DdY9jIUu0cASr5weVqO+16PxkK9WdYr05fxCrz3oV+qlM+4edJ6i
         3RP2k/Jk2bkPBbwAXn+LwlFrh3DRizKNjOpdLUigMRvXB2w6qionk/ZMxkRhskXGuZy4
         0xIw==
X-Forwarded-Encrypted: i=1; AL+hErEJq7hlnwswpSAGx7DOve4WglyBbretGHB2UE36Q4SG5MRcrAr1K8RMcfcJRSZT+c5L2H2qeyqGawA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFPd3IdfXnirmF3QvNb6iEiICQAOAXhZJ04Gnc8+QscINmI04T
	lNCOl5Z5sXneTKZQDnJPn8DY2Ss5VSemWZBgaFzeV4s62CEtz8kRExug
X-Gm-Gg: AZFdTZemvtO1YB7xlOfpEWAv2PhBzYI66ytbgaOwMlgdSpiZ4RotwvclIW1j057B9dG
	nzoYRNo/arzbNA7y1yoYJGElfHgK+2l4uJftOdIvQRZOyMkgtp+/G8DOKFntGC8vT52hohoc5+O
	g6jXlBTp62cQ6HbOnbwujLI2+VxixdBpmgni5s4PhdZ1dda6RKMrT6LJ8oh0SgKqQTyG1rxjxdw
	DiUf+Vy8kGAyj9k+CUkGXPvZ4hmhPNhPrNSO2cXVaun7fDn4FjXfyaOEfVSJge/xWUmBosDeOEz
	Eyp7NfOuEHSSmHkK1xbntzeCA+RsR+/CV3gGPy2jTU5WXx4No4xf71ffftgPD7MMamOPjXW/1MJ
	7QkxObZYscViQ8+HHJ4drHheEwlc/LX4+v24bbk9wZ3xosIQrF95g7iFx8NCL9G6BFKa1Ah3nYf
	e8JvOky6yI0jOVfziuPxixCyNE+bFp/aypSplOIHm9QES6VlaRSElUCS88ZV/i1KCLFD5imAojt
	xRUAMUTi9dE/G2lgJdjfwZZ4YsiPb4S8tw7t8VZC60H3WmjMkpGBItZ8n9lbas7rX+i2iUKXT1N
	rtC5OYelnpoYgSn7qBxM3z5fkNjKKiKvvIxqcGFZO71yNq1198e1D816AS5+jgd4i37M5Rcuw/w
	FhTAjLUaK2/yTCJHimfC0n1bDcsX8tNsaWJ2dWePbpMrNjSJ7H8WBCCcPXNnz9rzuUTqS+AjnH4
	8Wd4jIbyhkovKPUr/NgBg0
X-Received: by 2002:a05:6a21:4ea3:b0:423:25e:2fe3 with SMTP id adf61e73a8af0-430dce3a194mr20472676637.14.1798600793248;
        Tue, 29 Dec 2026 19:19:53 -0800 (PST)
Received: from fedora (n49-177-87-40.rdl1.qld.optusnet.com.au. [49.177.87.40])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4633e8666sm9857200a12.10.2026.12.29.19.19.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 19:19:52 -0800 (PST)
From: Ronnie Sahlberg <ronniesahlberg@gmail.com>
To: steved@redhat.com
Cc: libtirpc-devel@lists.sourceforge.net,
	linux-nfs@vger.kernel.org
Subject: [PATCH libtirpc 1/1] Add rpc_gss_seccreate_version() for RPCSEC_GSS version 3 contexts
Date: Wed, 30 Dec 2026 13:19:34 +1000
Message-ID: <20261230031934.3128975-2-ronniesahlberg@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261230031934.3128975-1-ronniesahlberg@gmail.com>
References: <20261230031934.3128975-1-ronniesahlberg@gmail.com>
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

A context can only be used with the RPCSEC_GSS version it was set up
with (RFC 7861, Section 2.2) but rpc_gss_seccreate() always uses
version 1. Its option structs can't take a version without breaking the
ABI so add a new function that does. rpc.gssd needs this to set up version 3
contexts for the kernel.

Signed-off-by: Ronnie Sahlberg <ronniesahlberg@gmail.com>
---
 src/auth_gss.c         | 22 +++++++++++++++++++++-
 src/libtirpc.map       |  4 ++++
 src/libtirpc.map.in    |  4 ++++
 tirpc/rpc/auth_gss.h   |  1 +
 tirpc/rpc/rpcsec_gss.h |  3 +++
 5 files changed, 33 insertions(+), 1 deletion(-)

diff --git a/src/auth_gss.c b/src/auth_gss.c
index 9d18f96..c89c764 100644
--- a/src/auth_gss.c
+++ b/src/auth_gss.c
@@ -770,6 +770,24 @@ AUTH *
 rpc_gss_seccreate(CLIENT *clnt, char *principal, char *mechanism,
 		rpc_gss_service_t service, char *qop,
 		rpc_gss_options_req_t *req, rpc_gss_options_ret_t *ret)
+{
+	return rpc_gss_seccreate_version(clnt, principal, mechanism, service,
+					 qop, req, ret, RPCSEC_GSS_VERSION);
+}
+
+/*
+ * External API: Create a GSS security context, set up with RPCSEC_GSS
+ * version @version: RPCSEC_GSS_VERSION or RPCSEC_GSS_VERSION_3. A
+ * context may only be used with the version it was set up with (RFC
+ * 7861, Section 2.2); ret->rpcsec_version says which that is.
+ *
+ * Otherwise as rpc_gss_seccreate().
+ */
+AUTH *
+rpc_gss_seccreate_version(CLIENT *clnt, char *principal, char *mechanism,
+		rpc_gss_service_t service, char *qop,
+		rpc_gss_options_req_t *req, rpc_gss_options_ret_t *ret,
+		u_int version)
 {
 	rpc_gss_options_ret_t options_ret;
 	OM_uint32 maj_stat, min_stat;
@@ -783,6 +801,8 @@ rpc_gss_seccreate(CLIENT *clnt, char *principal, char *mechanism,
 
 	if (clnt == NULL || principal == NULL)
 		return _rpc_gss_seccreate_error(EINVAL);
+	if (version != RPCSEC_GSS_VERSION && version != RPCSEC_GSS_VERSION_3)
+		return _rpc_gss_seccreate_error(EINVAL);
 
 	if (rpc_gss_mech_to_oid(mechanism, &sec.mech) == FALSE)
 		return NULL;
@@ -848,7 +868,7 @@ rpc_gss_seccreate(CLIENT *clnt, char *principal, char *mechanism,
 		gd->icb = req->input_channel_bindings;
 	}
 
-	gd->gc.gc_v = RPCSEC_GSS_VERSION;
+	gd->gc.gc_v = version;
 	gd->gc.gc_proc = RPCSEC_GSS_INIT;
 	gd->gc.gc_svc = sec.svc;
 
diff --git a/src/libtirpc.map b/src/libtirpc.map
index 0d0f2f4..cd28246 100644
--- a/src/libtirpc.map
+++ b/src/libtirpc.map
@@ -300,6 +300,10 @@ TIRPC_1.3.7 {
     rpc_gss_getcred;
 } TIRPC_0.3.3;
 
+TIRPC_1.3.9 {
+    rpc_gss_seccreate_version;
+} TIRPC_1.3.7;
+
 TIRPC_PRIVATE {
   global:
     __libc_clntudp_bufcreate;
diff --git a/src/libtirpc.map.in b/src/libtirpc.map.in
index 6c0b9b2..37a10d5 100644
--- a/src/libtirpc.map.in
+++ b/src/libtirpc.map.in
@@ -300,6 +300,10 @@ TIRPC_1.3.7 {
     rpc_gss_getcred;
 } TIRPC_0.3.3;
 
+TIRPC_1.3.9 {
+    rpc_gss_seccreate_version;
+} TIRPC_1.3.7;
+
 TIRPC_PRIVATE {
   global:
     __libc_clntudp_bufcreate;
diff --git a/tirpc/rpc/auth_gss.h b/tirpc/rpc/auth_gss.h
index f2af6e9..34dcc7e 100644
--- a/tirpc/rpc/auth_gss.h
+++ b/tirpc/rpc/auth_gss.h
@@ -56,6 +56,7 @@ typedef enum {
 } rpc_gss_svc_t;
 
 #define RPCSEC_GSS_VERSION	1
+#define RPCSEC_GSS_VERSION_3	3	/* RFC 7861 */
 
 /* RPCSEC_GSS security triple. */
 struct rpc_gss_sec {
diff --git a/tirpc/rpc/rpcsec_gss.h b/tirpc/rpc/rpcsec_gss.h
index 4fcdc29..725545f 100644
--- a/tirpc/rpc/rpcsec_gss.h
+++ b/tirpc/rpc/rpcsec_gss.h
@@ -113,6 +113,9 @@ extern "C" {
 AUTH	*rpc_gss_seccreate(CLIENT *, char *, char *, rpc_gss_service_t,
 				char *, rpc_gss_options_req_t *,
 				rpc_gss_options_ret_t *);
+AUTH	*rpc_gss_seccreate_version(CLIENT *, char *, char *, rpc_gss_service_t,
+				char *, rpc_gss_options_req_t *,
+				rpc_gss_options_ret_t *, u_int);
 bool_t	rpc_gss_set_defaults(AUTH *, rpc_gss_service_t, char *);
 int	rpc_gss_max_data_length(AUTH *, int);
 int	rpc_gss_svc_max_data_length(struct svc_req *, int);
-- 
2.56.0


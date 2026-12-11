Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011613;
	b=yEeSOvG7ebtMmM9I0GWhP2FYIdZwOYL53HvyYTG0QXQ7/bSrNypRZykZfxjEFC4pqeMK
	 BLidJFhoSPicr5YPpx2/q9S9F00gObs2689mxC+xKXkxTlfd6nYPxN3dFGClKyZRpR3JA
	 nQzhE5LaLmvoFwFEwqKg0O5PpODNvsJrfskmIrO9n0p/6xemuo+2vUBk4EB6SC5LFgbLd
	 Ndy7BBddyC75hKi6w1+fAf1hQNqqRQ/gKCD9YB+ZUfhCWQwE+pX0T3W6AAIMmwiv3sn9D
	 FPAHSxaohB5IenFbqop+bavWyZVTEw6c8yXwv+b3n8ngaBqR5DkiLXv67XZLHhRfJFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1yn97t/EwGqcSGz8s6EFqtsgNVozgs7UEV62wgP2wdQ=;
	b=x/nyJR/x3JDJWOQsdJDZWe9UCecDftcSMAbuPkjWhr3SoUzDTjm+anOkMtxB+Urt2Irn
	 ygUIP4QeX1Ltghc6I1KB4E2Kkrt1srvrdJo54cUk+8n8pa0LPpYGraOyRUiJGyFOt7ju8
	 7vpoTvTAiRxJz46PX52Tg73Dm/xvvi6P2Q7s65e6wUHHsioXNf8oNiMQHmgIkevadDS6e
	 Vw2oySBQD/jyR6jrKE9nMDf8qptydvQEvBMDi8RHdW8chIqA7e2Yci5ObN90RASYQGHYh
	 RWeGX/HLkWURss8WKjd/axHoHEXgu7HtSU8K4dsYuSBNMGwLm6gssQQjV3sXPduJpBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jXmsJLkz;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86252606A33E
	for <linux-nfs@vger.kernel.org>; Fri, 11 Dec 2026 17:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86252606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jXmsJLkz
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c344258d79so722059e87.0
        for <linux-nfs@vger.kernel.org>; Fri, 11 Dec 2026 09:53:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797011612; x=1797616412; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1yn97t/EwGqcSGz8s6EFqtsgNVozgs7UEV62wgP2wdQ=;
        b=jXmsJLkzWvsUiljJPawJ3YVTRqmxoLgbpdooZ8jqlc9xcG+g2LQceYOcLgB/YHBUS5
         7MXKoRaKTEIPmYDcrmTb9wOfG5r19rM2kLKoMW6dGslX5HUmH2KTSVFp+JwMHN/bzy3V
         TNCVmCmRSOcx7ScjIZ7tdbxA3PKCHhJSkZ8nRZiB9DpRA6DzXxJvvMCHMKdopM4EUh1J
         ZhA5t3VhyXGpjSUEoZ1ThAj7g7YJlCSsaCvPWlfD1LNlxnfelpl74+7Pno4F9ev8k0d3
         tj6q2NMkwXcA7xnD0pfTPZn9EasYejMurSveUbUkJqcZTd0s+bMm+obpsnEfxi1xQDCt
         JDEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011612; x=1797616412;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1yn97t/EwGqcSGz8s6EFqtsgNVozgs7UEV62wgP2wdQ=;
        b=QDvfX38skGPBETyZZLkzdCns3fn8U7q9DkP49I5q8wTG7FKr5eruftSsv7DcMvv1ON
         LNRjEEXq7Fr7ufCjuDT60j4xMSpkiFbv3Be9ZgatwQn0DtgLviAUkvPLSn/R9/09/Wg+
         obeCdKhjyslrWjZhn/D9XlEo47qZ6L3bQh20TN4We83CHwXNgQeG57DNbDx4LLOsrfFD
         F9W+OtG2mN/gSD+Y6b4unKsq0XUAIYUHufm6F1FuZFFZ+uOW79xWvyymMSnCvXS0ZpUk
         BZylkRIbE5rZEgwXDZqaDEQdEJlGZT7rCr8yDxPcctm9XglHHC1QOjf6K5FO7WHS5x4m
         UzyA==
X-Gm-Message-State: AB4q+uGv3hGnlnaf5KUut1tykR1TlauszKNhJziKyMkJlN1JvFXbqY2K
	pteGeGS3FHZEfd+5I8LOoI6aqGMMrwSJNZKqwrcO5AzuXET2FZG1yn89
X-Gm-Gg: AZFdTZfv+rtbTV1XopsM7gJcwM+yEHIbgROWH97Z5JJa6bKbTq73ELa1p4ffpHLM6vp
	Xa4lzEnTVDTD6N404J22kNbVXcW7X924Tfle01SDAp+mc4cHgiGcw+TKADe5DrLMmhrgo/Tr6V5
	SWhu6/P0L4wefp6kt7ycyiHhjCvEQ4gVwI4jajoViuvFxxSGGs1gv62vOciEwSa3ZwmFSNeJsIT
	j93gMX6nEkW+T9KU0QNTLXREPBorUAz0BTRAXF0PbDQtaYHMIYx6PaN/MEQt1kVveXcldJ9mNax
	BGA9azFY+89kjdyeJIFoPOKDI8aQ+Ycqi04HMPTdH6cbKEpjcNACk0FqoGZ616MmZzNY0NF32eI
	aNnQDUobsWscKqgJECKSxdDZiL1PNfctbk8U6mGE4cn8D3YjWNqcXwkrcW8XzCWLk6HpiS0NcTv
	FZZaUNgcVn0c0rhyCe/SThZyfgUKNRBZsLLGN8Dxiw1oPuu++scWrwnz3NVmRvqf/3utE4sIZOu
	iEIBiMQqUBrc9aoD+prZeH7gpAwubA0pSwg5C/lNbVBTNX1DyPIXcKBT44/LchBJS42ALlBIDIa
	NXs5TlqKq7k9UmTJBzt0dfbgE0g6QRl43Uf61dSfMPxqL53u
X-Received: by 2002:a05:6512:3baa:b0:5c3:98a9:3648 with SMTP id 2adb3069b0e04-5c512797e49mr29336e87.11.1797011611545;
        Fri, 11 Dec 2026 09:53:31 -0800 (PST)
Received: from desktp.localdomain ([46.187.51.126])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b2932d301dsm6579331fa.38.2026.12.11.09.53.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:53:31 -0800 (PST)
From: Lemonlsniket <chernovyaroslav228@gmail.com>
To: libtirpc-devel@lists.sourceforge.net
Cc: linux-nfs@vger.kernel.org,
	Lemonlsniket <chernovyaroslav228@gmail.com>
Subject: [PATCH 1/3] Convert remaining K&R func definitions to ANSI C
Date: Fri, 11 Dec 2026 20:53:08 +0300
Message-ID: <20261211175310.490754-2-chernovyaroslav228@gmail.com>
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

c23 removes K&R style func definitions, fails build on clang 23
gcc builds this normally, also ok on musl because autoreconf switches to c17 at configure phase
convert old def's to ANSI C

Signed-off-by: Lemonlsniket <chernovyaroslav228@gmail.com>
---
 src/authdes_prot.c |  8 ++------
 src/bindresvport.c |  4 +---
 src/crypt_client.c |  5 +----
 src/des_crypt.c    | 21 ++++-----------------
 src/des_soft.c     |  3 +--
 src/svc_auth_des.c | 23 ++++++-----------------
 6 files changed, 15 insertions(+), 49 deletions(-)

diff --git a/src/authdes_prot.c b/src/authdes_prot.c
index 227d08a..884c437 100644
--- a/src/authdes_prot.c
+++ b/src/authdes_prot.c
@@ -42,9 +42,7 @@
 #define ATTEMPT(xdr_op) if (!(xdr_op)) return (FALSE)
 
 bool_t
-xdr_authdes_cred(xdrs, cred)
-	XDR *xdrs;
-	struct authdes_cred *cred;
+xdr_authdes_cred(XDR *xdrs, struct authdes_cred *cred)
 {
 	/*
 	 * Unrolled xdr
@@ -70,9 +68,7 @@ xdr_authdes_cred(xdrs, cred)
 
 
 bool_t
-xdr_authdes_verf(xdrs, verf)
-	XDR *xdrs;
-	struct authdes_verf *verf;	
+xdr_authdes_verf(XDR *xdrs, struct authdes_verf *verf)
 {
 	/*
  	 * Unrolled xdr
diff --git a/src/bindresvport.c b/src/bindresvport.c
index 7b2056d..eea6589 100644
--- a/src/bindresvport.c
+++ b/src/bindresvport.c
@@ -57,9 +57,7 @@ extern pthread_mutex_t port_lock;
  * Bind a socket to a privileged IP port
  */
 int
-bindresvport(sd, sin)
-        int sd;
-        struct sockaddr_in *sin;
+bindresvport(int sd, struct sockaddr_in *sin)
 {
         return bindresvport_sa(sd, (struct sockaddr *)sin);
 }
diff --git a/src/crypt_client.c b/src/crypt_client.c
index cd6f7de..e8f4853 100644
--- a/src/crypt_client.c
+++ b/src/crypt_client.c
@@ -41,10 +41,7 @@
 #include <netconfig.h>
 
 int
-_des_crypt_call(buf, len, dparms)
-	char *buf;
-	int len;
-	struct desparams *dparms;
+_des_crypt_call(char *buf, int len, struct desparams *dparms)
 {
 	CLIENT *clnt;
 	desresp  *result_1;
diff --git a/src/des_crypt.c b/src/des_crypt.c
index 1d1badd..6dd16f6 100644
--- a/src/des_crypt.c
+++ b/src/des_crypt.c
@@ -68,12 +68,7 @@ static int common_crypt( char *, char *, unsigned, unsigned, struct desparams *
  * CBC mode encryption
  */
 int
-cbc_crypt(key, buf, len, mode, ivec)
-	char *key;
-	char *buf;
-	unsigned len;
-	unsigned mode;
-	char *ivec;
+cbc_crypt(char *key, char *buf, unsigned len, unsigned mode, char *ivec)
 {
 	int err;
 	struct desparams dp;
@@ -95,11 +90,7 @@ cbc_crypt(key, buf, len, mode, ivec)
  * ECB mode encryption
  */
 int
-ecb_crypt(key, buf, len, mode)
-	char *key;
-	char *buf;
-	unsigned len;
-	unsigned mode;
+ecb_crypt(char *key, char *buf, unsigned len, unsigned mode)
 {
 	struct desparams dp;
 
@@ -118,12 +109,8 @@ ecb_crypt(key, buf, len, mode)
  * Common code to cbc_crypt() & ecb_crypt()
  */
 static int
-common_crypt(key, buf, len, mode, desp)
-	char *key;
-	char *buf;
-	unsigned len;
-	unsigned mode;
-	struct desparams *desp;
+common_crypt(char *key, char *buf, unsigned len, unsigned mode,
+	struct desparams *desp)
 {
 	int desdev;
 
diff --git a/src/des_soft.c b/src/des_soft.c
index e6fdf20..0e95334 100644
--- a/src/des_soft.c
+++ b/src/des_soft.c
@@ -53,8 +53,7 @@ static char partab[128] = {
  * Add odd parity to low bit of 8 byte key
  */
 void
-des_setparity(p)
-	char *p;
+des_setparity(char *p)
 {
 	int i;
 
diff --git a/src/svc_auth_des.c b/src/svc_auth_des.c
index b096e08..15409ae 100644
--- a/src/svc_auth_des.c
+++ b/src/svc_auth_des.c
@@ -104,9 +104,7 @@ static struct {
  * Service side authenticator for AUTH_DES
  */
 enum auth_stat
-_svcauth_des(rqst, msg)
-	struct svc_req *rqst;
-	struct rpc_msg *msg;
+_svcauth_des(struct svc_req *rqst, struct rpc_msg *msg)
 {
 
 	long *ixdr;
@@ -382,8 +380,7 @@ cache_victim()
  * Note that sid was referenced
  */
 static void
-cache_ref(sid)
-	short sid;
+cache_ref(short sid)
 {
 	int i;
 	short curr;
@@ -405,10 +402,7 @@ cache_ref(sid)
  * return the spot in the cache.
  */
 static short
-cache_spot(key, name, timestamp)
-	des_block *key;
-	char *name;
-	struct timeval *timestamp;
+cache_spot(des_block *key, char *name, struct timeval *timestamp)
 {
 	struct cache_entry *cp;
 	int i;
@@ -455,12 +449,8 @@ struct bsdcred {
  * the credential.
  */
 int
-authdes_getucred(adc, uid, gid, grouplen, groups)
-	struct authdes_cred *adc;
-	uid_t *uid;
-	gid_t *gid;
-	int *grouplen;
-	gid_t *groups;
+authdes_getucred(struct authdes_cred *adc, uid_t *uid, gid_t *gid,
+	int *grouplen, gid_t *groups)
 {
 	unsigned sid;
 	int i;
@@ -519,8 +509,7 @@ authdes_getucred(adc, uid, gid, grouplen, groups)
 }
 
 static void
-invalidate(cred)
-	char *cred;
+invalidate(char *cred)
 {
 	if (cred == NULL) {
 		return;
-- 
2.56.1


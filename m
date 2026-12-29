Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798502724;
	b=11Km4DCXADB4hIK1Ix+GUDKNy3O8RmsbrcUYEnCR4xa1abCBg4LzIrxAO5HqTjBwptyc
	 SKeqRDe+2pN6OqgxRPVmqX0bOOk49E8SHPV0UpA1y8aKAA6XPsYMEgRWfMeZ2mY9DDtOV
	 MwzXG2AdhFda1efWeXzc/8FoEs9VdbbAaic2D70bWH9kP3DRvKiP2fdvmEQufYQsBUpxd
	 8Dg6UWzbtgne0Ta4xFrYJINr8sSpuVLwseZazNFTkMIXKbh3QGYIT/59KrJg6ihWJlQA0
	 Z8PlKrLGSPMtHpHfo8ETzE89XjDSWkayq80+nPBirCIsDkvDyPfF1j+NkIMM8ZWVtRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798502724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KJwP46N42kCDWrQgae/tNVgMmoXaRrzqpi/nRnDFZcI=;
	b=WEBBMf+rXYCjQI0agFWNvsB9E8xRtDq3Ntl9ryM1oWt+aeqNkQKzW90UMG4FdZI9oPyl
	 kCo5spTZWjdkaBa8JgIEWl/txZqmnUKlQvCsA0VJOKgbHK0f2hp0pPq/4ZhahDaZk0XHN
	 gFDXx6NBMGD06iJH8gtBMiZvn19NXLmuHSS3VqdWG/WxEcNPceWxSUeSy8mw8JB8+StC1
	 86bGgveBx4CgCUAeh8OptwCECbsj2/UlGrEhFdcvhYrRQ/Sioba0KCVlYDcjDMYq/qVmH
	 /6iYsU5LyUJSDU8J7OlH5wJysQT38b46rKDG1E+Tuhx/J5BxiBqw0EPCfSAwzSNUCUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WWZP3XhY;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FC04606A335
	for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 00:05:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FC04606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WWZP3XhY
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so51110655e9.1
        for <linux-nfs@vger.kernel.org>; Mon, 28 Dec 2026 16:05:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798502721; x=1799107521; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KJwP46N42kCDWrQgae/tNVgMmoXaRrzqpi/nRnDFZcI=;
        b=WWZP3XhYmPXF7XU7aV3m+IWGZtVvyOsD3pch3R2mPYlyxtH9PD4gB2+wKGFIdnwspd
         ZyAdRftNKrlp8rNQJhw9euuPFjnpt58uoG7YJG6S9o9+LTapZS0j8BYAuYgOMbokJLiF
         dRT362t+juWwWuY24TD7CDlg1+MR3RlwX51Z1q537yHmyyuOb8zwdYkK18+26TtUeM8F
         K1tFSZtFRDKUFrOMPWcx1G4X3eLgn5FVWz3el3kzOK8DTg1857UejqbzZcu/UbTNWEec
         pppGYmZt6na8QUbRdUk0M/aK3H+bRntiuYgwSALOfAQOIoem6cXQWmaBsV6lNvGNaTN6
         D8yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798502721; x=1799107521;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KJwP46N42kCDWrQgae/tNVgMmoXaRrzqpi/nRnDFZcI=;
        b=rB3rlObzyBomdJH3N+TCz/5jC5Z3DOcsCKXXENMxBUH4anWV7Ar+EgibFDmtjtjb9v
         UY+be1N9hK9oczwiBYC9bCtSi2NFB3ypwW47tJGoSHmM1w9kGKfXco3mNUEnsz5eRof8
         C56hu/xZOrfE7lrdkvVWzIbyyg+rZYO+H/+jlTyB48r5AndtTZ2u3JvF/Ucc+7qa0G3R
         WgIbieqYQ3qxKeJF1tKM+sd16lsfjf3oozMnytPVHEXZsu4QdM5Eq4EOK2vUKl31697b
         O/bFECIvWwrlAVX87lkEozXx4FuVSdFMUoUIlz+VuuV/cnStN2dnprnyukWqlq5RKxtW
         hRsg==
X-Forwarded-Encrypted: i=1; AL+hErE/b/FchMrk5+P5sqVf7Iqk1kmxTyaV2nrwj9vt4OZIZNaBxMTa1RSpRSBmwuQhitYWPRkgY+upVE8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8ttZuCrg1IZH9bs7Re248/tuj+6TaItGha8TvT6nGp6T39BKz
	somCqbgvbuVb+APsNlHKIX3VtimAL4CBEiPOr/gOxJmMwe0DzvH2dLjh
X-Gm-Gg: AZFdTZej3XvYCX+7W2CtZjvsmTIwyhSdbeE7HAgsUjumHh9CXHkT+t1L0RmzN0xTy5I
	Q/RCgSjJtDl4TGQ91BmOV6Z56dJZzdjI4s/FydrqqIlNMsaVE6jvFVsuJTFLIl2pw9uF1I6fgeB
	UgV90g2njWaje9aTUIJ4+AFbaFwcy2DMYyro6Du/1xJrgLmQDhPiI8L0lHWmVIKVbsVkOTUTiet
	KLQ3FTFj1aFUfcrCL8HpEx8PdUL+68kS8PsIosn5umSAMN5D8B4GtZ0k2dKI3OPzCK03rqzbRgb
	zZANLg0yfifnOiTpvARQ93CVsVh/Y/mRhXgbCUA7Y5VzlJnw/yPta0WJ0GelKbFza6nhF/dENTo
	9gRDrmg/zwsooerbUg/4aPgPWMpPG9b2cn07IYjfONXCN7nmMph174i11ezjqBnPTPn4VB0dt10
	OvJ5fqFhLtrYYQH67ylSdmzHzF/O86NuaUMfYZ2ZYRc/dS7vvWYktIblBsk8TUO9pAtqrBIAqFA
	VWftLCX4cO8usFkI7XvrydFGpfkG7it4T2kpP5849ZztKcxIdDh5KnBsFCJy2PZkLvk/zIqSDK4
	kNzQjNjFQLKnDy7K66DIhh/wyCvi+th/A3Wp8wwJR/MV81Jc1Iwrl5dox5yHVYINXh3Y9Xj6SSy
	gCZP2gDojHEI/7nt6NgYUDZA9K8loBWiCFv5UYTFtKtR6znMcqx9ldFB3sRtjWeeKXdal
X-Received: by 2002:a05:600c:45c3:b0:4bd:ab80:92f5 with SMTP id 5b1f17b1804b1-4bdcf8aa30bmr322599105e9.15.1798502721249;
        Mon, 28 Dec 2026 16:05:21 -0800 (PST)
Received: from nixos ([2a0d:e487:147e:96aa:d701:3718:7108:e89d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm510940235e9.3.2026.12.28.16.05.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 16:05:19 -0800 (PST)
From: Titouan Ameline de Cadeville <titouan.ameline@gmail.com>
To: David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Steve French <sfrench@us.ibm.com>,
	Jeff Layton <jlayton@kernel.org>,
	Wang Lei <wang840925@gmail.com>,
	Bryan Schumaker <bjschuma@netapp.com>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	Thorsten Blum <blum@kernel.org>,
	Tim Bird <tim.bird@sony.com>,
	Yingjie Wang <x-professor@outlook.com>,
	keyrings@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	netdev@vger.kernel.org,
	Titouan Ameline de Cadeville <titouan.ameline@gmail.com>,
	BINAND Nicolas <nibi8z@proton.me>
Subject: [PATCH 1/2] keys, dns: reject dns_resolver keys not requested by the kernel
Date: Tue, 29 Dec 2026 01:03:09 +0100
Message-ID: <20261229000331.333645-1-titouan.ameline@gmail.com>
X-Mailer: git-send-email 2.51.2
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

dns_query() requests dns_resolver keys while using the private
dns_resolver_cache credentials, and the actual lookup is performed by
/sbin/request-key, invoked via call_usermodehelper().  That helper always
runs from a kernel worker thread, so it executes with init_nsproxy: the
initial network namespace, regardless of which namespace the original
caller is confined to.

request_key(2) and add_key(2) let any unprivileged process create a key
of this type directly, with an attacker-chosen description, since no
->vet_description() or ->request_key() hook restricts it.  The key type
is marked KEY_TYPE_NET_DOMAIN, but that flag only scopes key lookup and
caching per namespace; it does not confine the upcall itself.

The combination lets a process that was placed in a network namespace of
its own (CLONE_NEWNET, obtainable by an unprivileged user together with
CLONE_NEWUSER) with no network devices of any kind, and which therefore
cannot originate any traffic in its own namespace, still have the kernel
perform the resolution helper in the initial namespace and read the
result back through keyctl(KEYCTL_READ).  This defeats the isolation
such a namespace is meant to provide, and can be used as a channel out
of an otherwise network-less sandbox.

Add a ->vet_description() hook that only accepts creation under
dns_resolver_cache, as was done for cifs.spnego by commit 3da1fdf4efbc
("smb: client: reject userspace cifs.spnego descriptions").

This is visible to userspace: request_key(2) and add_key(2) can no longer
create dns_resolver keys, even with CAP_SYS_ADMIN, and fail with EPERM.
That includes testing a request-key.conf rule by hand with keyctl.

Fixes: 1a4240f4764a ("DNS: Separate out CIFS DNS Resolver code")
Reported-by: BINAND Nicolas <nibi8z@proton.me>
---
 net/dns_resolver/dns_key.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/dns_resolver/dns_key.c b/net/dns_resolver/dns_key.c
index c12bf47d6363..68def1b7596e 100644
--- a/net/dns_resolver/dns_key.c
+++ b/net/dns_resolver/dns_key.c
@@ -14,6 +14,7 @@
 #include <linux/slab.h>
 #include <linux/string.h>
 #include <linux/kernel.h>
+#include <linux/cred.h>
 #include <linux/keyctl.h>
 #include <linux/err.h>
 #include <linux/seq_file.h>
@@ -34,6 +35,13 @@ const struct cred *dns_resolver_cache;
 
 #define	DNS_ERRORNO_OPTION	"dnserror"
 
+static int dns_resolver_vet_description(const char *description)
+{
+	if (current_cred() != dns_resolver_cache)
+		return -EPERM;
+	return 0;
+}
+
 /*
  * Preparse instantiation data for a dns_resolver key.
  *
@@ -309,6 +317,7 @@ static long dns_resolver_read(const struct key *key,
 struct key_type key_type_dns_resolver = {
 	.name		= "dns_resolver",
 	.flags		= KEY_TYPE_NET_DOMAIN | KEY_TYPE_INSTANT_REAP,
+	.vet_description = dns_resolver_vet_description,
 	.preparse	= dns_resolver_preparse,
 	.free_preparse	= dns_resolver_free_preparse,
 	.instantiate	= generic_key_instantiate,
-- 
2.51.2


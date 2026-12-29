Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798503419;
	b=XVr8bNOWhgg5ddI42iejRhTRGFh6mE3QT391B1GRLzcqwnrVvPH8rDAmrSvB87Xq+GfY
	 u0GzH7vOvikpIc9ujbh+OSBCSHEGlXkUbsMVQzBKSr4X/M9y5rcJ74eh4wQcc7r+BCeei
	 kxwVTp3psQ02qrXO4J/dOXpmz1vBAjcAKp1q+ZqXHJ6ddrrw+fID3Fu2AgBJzlT/rcIe+
	 e6qmajBvXmJtsiYVRn62osTw3jJC0hItI7pbfNnpt53UgibsCv+WIrRw53Q0pu1NfHu96
	 ufklV6gSO+4vvkdreWcjJUtAtdl3UeKPl3cVyX40ocOzMDqhtxexi3ecnb5F8RHBaFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798503419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jtLonIYeeh7PX2GYi5utvVhGDbx+7tb9tCOidF3bmlQ=;
	b=RpMVSNO58Ui2dQuTQGAqeVgpw7FUZljsRBPEEwnq9FgWSm9E4TzGrIG0o1h4UgS8w6M+
	 90WIZJxFsvIVPQLRNJbWuCTn7u6bo5jfl8gQFIVA+lPdqNPWOfXnkH2kg1sKdz4F/IVJM
	 KsTHBiM0W/+IHX+pThrpuT84kBu2EdVlYpvb1y9Ycei7hFetEiDAwu+RqEZJasN8Zcjii
	 ZsGTF/8oZQTBR+/4N+AepuSh2DNk7MTls0s9pK+TsRp7DDfiP9QLFbGv2nvOKKuippv7J
	 bzwXNtvIpykZrw+/f6wKzCXqAaAXr/QG+268C5F3/JfUa14XBr3txMjCO4J/QV58qrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UuaVSLoR;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F47606A330
	for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 00:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64F47606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UuaVSLoR
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f1540b4945so1589924f8f.1
        for <linux-nfs@vger.kernel.org>; Mon, 28 Dec 2026 16:16:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798503417; x=1799108217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jtLonIYeeh7PX2GYi5utvVhGDbx+7tb9tCOidF3bmlQ=;
        b=UuaVSLoRG4ji+HCKEf02ppugSvRsvOWFGxs46P/krDKUajMtojHqB2SLdRPVxm119s
         KxuioHdZZKtoqPOvWbggdR5YwMgqE83IOVZCCIz1ojQWiuALJSwOBo5q1Fhccjvc3/C0
         dhTjUS9vOmpo+XWK6in1G8wfmfsyffUVlMOCtv3Y4wkAnoC8s2u6Wwin4UKLM9gMbAMC
         0+c5PedUY2o31y66JIz/dDEF8OWFiioOrn8O08qORDRCqVTsotzFvl3MMtZBb8EF+r61
         S0Oyz+Yc/cAgoJkEingHJgXDCCr1HHmkWwYg/k180xaoilNY1eRqrjVHpxzNyONHl1Eg
         fg/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798503417; x=1799108217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jtLonIYeeh7PX2GYi5utvVhGDbx+7tb9tCOidF3bmlQ=;
        b=aiTNQARXc9QnkxNn39SElmCwi7LWsSg2Gawio6ZZJ/ZBUDkG+79L6O/yh13dVkd1Aw
         QBcE+X7ivo6djXEoK5bQqDrP3D7FDCNpjq0o4QNopHBMSMzCr7ZCpbk9Gy/so1Bo0iZv
         PSVcK+g9N1hMM+OiAk/ldGXDl7SRg72eL7e5rc9cCbu8J+6qoaRf5qS3Vfi8z6jqQkRf
         pdsBI0pjNxqoBqI7bJhJ08cZE4As73WdhTF0GcVuf0wMNTBIaJh4D7YKthJiLYqyHbZv
         QQSVqRXnYY6BoXmQlgMrJ7H2pwL7fMmI0CCl8Yrj09Zecio96+grOFlhOzb3bb4wpsPf
         iY9g==
X-Forwarded-Encrypted: i=1; AL+hErEEwJa/gU/BLC3g0fEqE0p/Xu6iw4UocmhBGO6oYr8Ew38HZz3LN8eEnFSm8pJKZHlJRjk7iAJ5YRo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4QfZGrOJytGSZVU1V9sX7NAaFZYHxZyG1uXQXdQNCXTlQsRPo
	uM5NuFwvzA7ODHX1WDuh+YMkl9P7KrNhyg92QLramVcne3BxP0nTbEz9
X-Gm-Gg: AZFdTZc5v3Z+1u+jp2yOjV769NKnDYQEuINOcAjPBV5HHawcl5wsHnjv4Ga5VEZtpxo
	TrOoeCtlFuPoeD4QMiF5HN5EBuC6KOsbjewbMhSRzMiGOsk3/DcbrVzRGGa3CP3Rb3cpO9ua4si
	puPy8gHYxabIrPM3GkycT/EuViJZJBxwMHmRnwUQrSoxf84oyLQ8cTcdHBhefKAVkH5iRRauADR
	/OQIJY2thW9gDCLBda4EvgJ9ADqRauKNLoNtmKkADL/YiC8wKv6Tu9gITjjywo8vPKKEfLpC+lC
	PFoYsQeBX8L7Hx90JXKpASoXLONndfC1oHCOCtwwBLxNRdgIMVkJcK/jmSfh7Hqfqt/rtsN1Ry7
	Atwe/ZqM1e39aoYJc524lONSl+AlCS0goZRXNZA+bY2LtGMjB73yjmvf7ybpNNOtN6wMvrNfKiR
	2WpsigfvbIbFLyuFOCx+bf43CKDtP7At0TfmSZFBemnEmzq2EKVgGWivWytE4wVr7yXgp+8KGf4
	EFndLjcLldk3I4qmqB3i7aO5+7Eu2h73X8+wttqTS0ScK1SgA+sSQAWyMyoCnURXgMRpkMgvFkF
	kYi26eKqlleJcXLz8xfVPNeJNNR6kFX4BZTjfyOekwXWrTM1HdkPTFOqZIZGVMrxE54LuiOr2Ii
	KZpf67374m07+61elGs5/jIp39jCCV0IrqzTBCaGLcRMGYA==
X-Received: by 2002:a5d:5c81:0:b0:4f1:515f:9a24 with SMTP id ffacd0b85a97d-4f1515f9cb7mr19038893f8f.50.1798503417384;
        Mon, 28 Dec 2026 16:16:57 -0800 (PST)
Received: from nixos ([2a0d:e487:147e:96aa:d701:3718:7108:e89d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f15dfa20e7sm21211580f8f.4.2026.12.28.16.16.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 16:16:55 -0800 (PST)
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
Subject: [PATCH v2 1/2] keys, dns: reject dns_resolver keys not requested by the kernel
Date: Tue, 29 Dec 2026 01:16:37 +0100
Message-ID: <20261229001646.338502-1-titouan.ameline@gmail.com>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <20261229000331.333645-1-titouan.ameline@gmail.com>
References: <20261229000331.333645-1-titouan.ameline@gmail.com>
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
Signed-off-by: Titouan Ameline de Cadeville <titouan.ameline@gmail.com>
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


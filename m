Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660084;
	b=N82TrmO0GqY4P52QxtMhSuAECkwtqsVQF/8btq8pqtjKHYp4hBeXaKnHZvCu+UVFiUbY
	 q3NQzI1KOKOfh6HnKpYIvns6lz1rR88bTNFKJtIBet8wfuIXNLYRScHdJjpGjy60xvgjw
	 OkS2mv31LDLz9W0UOKCun1dxha6QxiMWl6yRrpwAXtFO/FTrFys60s+8IZ6GjMimclwEA
	 nu/n3AM6EjvwRlyjifRP7iPSayTeAHpFMyl5eHMwvt75AtQDg0OSOLAaAswz003CSP6cv
	 j24ovjs7jZtGiJLU1orzBTM0zPOUSFip5V9cQsFlCHoWCKJMJ4KhtEmcm1wVtijmOMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3SSqs1aka/m9J4uuxLf0Fg+x8DVNFtrsm2oIEv/dDO8=;
	b=xYkm9PnMnZe3aSq+8FDBjQFDnkv7QRuJNimaZMjcvscOcd9N8X63BzqiY0DBwbaxcMSC
	 rTyoXVW5kzK2nYLcUQRVE95ejMWTbXVi3V0YHUzG/UkzomT3g5/lC8yEL6Qi24NcBU+aR
	 usSkXnk0LNPku1sqgjr4HknsgYiR8okQ8YImjNfv4oVGnyfL+CGKSGmXVolj50FRhAbW8
	 tRejXzGZh0Xlf8Gp4qLjgL09XniWUqq1HqWxubapO68VHQVfVQ3pTQP5rUc6MsfLKiiix
	 n/MUkZ+Y/AvKUuFLM5W5/eyy+40P/Owr0mL+NOq82fkcgKllvWW6xyYtRoe5ETNZZIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QS//xtVv";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22AF9606A689
	for <linux-nfs@vger.kernel.org>; Wed, 30 Dec 2026 19:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22AF9606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QS//xtVv
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f1507310a7so3194986f8f.0
        for <linux-nfs@vger.kernel.org>; Wed, 30 Dec 2026 11:48:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660081; x=1799264881; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3SSqs1aka/m9J4uuxLf0Fg+x8DVNFtrsm2oIEv/dDO8=;
        b=QS//xtVvvMiuEzyOP1fit7l3nBchmZOcch1xUMcZZ4z6OWF7A37hwNV11y9C72hlxk
         /pEeF5+OG2LycZ3md2uWgrk6WD9+CZ+FcGpWHiUHQD1d66BQVJnFJB6V8cXFV6ykUsEA
         FHA7TESZJuRRw2cfGZ7/Vlk/9dxcs6EhEs36TUwrYHMy1F3wYWfJH62wm4Bl38KSu8iR
         dVm9HloEojhu/5Fo7VNDOWIkYYCjknlqkLAYD2F1YYFmgxh3zN/ObhL/woo6ngccsIcK
         zcMIFNPVJ4GV67MkLZYTzIbF8trrifCgGqo+ePH1hThsfQqD1FHypmltVh8SdqXFvVQn
         ONqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660081; x=1799264881;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3SSqs1aka/m9J4uuxLf0Fg+x8DVNFtrsm2oIEv/dDO8=;
        b=NGnBXzfnOT2J7e7SeMtVVfiljB9q7RdqutuuzukdIWcIOtEbo5znKamJ7jooGr3h+T
         k1gPjSSDYevBRWmJ4scnunIA/43pHr2REevZ+qCsd8G0k7dMsbOB95cIM+2Zvt/0v2s1
         xhUJRgOHZGNEo/AINaYO0YBl8vc3o46GYIxnMlOvqOLaPrx2DO/zzVNq7c6o5Bz0/78G
         s3wNL9vN8Z8dFCkn/Vnq/92caIj/fcIy1xrOddb+M/T7qbFKJi2BakQNbbVTJH8iz7kA
         BlT+g1+eaXbJ+tePe4dyibYiEQo17Q7EQrjUlY7rc0FDa2quxthTvc3KmjgscyfzdJPd
         tLog==
X-Forwarded-Encrypted: i=1; AL+hErEMpM4NC289P1gV4clAlfULSBAgAQ8kKULaHg39H+FQBUe8xyvbabATNT0xYiy4L6OgD2jOiFoK7Uo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGe63JxeD4fC1oxp9iFDmrbi+wFWm4SRXZZNkvJuoOICxwxZc8b
	1ezSU6IxKkqBGOBKdw2IXh/ChvZIey7bw+7hAzOtHiSD2lO7h8p/YpEU
X-Gm-Gg: AZFdTZdTlpsgqkpRei2jwffohDddJgJU69UYm16nFQJBhRKg75hvtpFcY6W4wEhOCTD
	x83uTaep7YcvfOuYVLwtmcr59r2sa6sn1xCls8FlCRtuF5X3+GN8mkHNkaJz+Xv0swIcUIrn0v6
	fCUVuz3vmAA86K0KMmI45n3plY8z7k7xGM6sofhx6akUXlDzfx2c2pcku0qFwkkjflTo1bFKzY+
	c/30YzmCNS2CJgbJCnlpvyV6Of734Tc4T0Dbl3sVbhuXzgVfWVFxbZXFEOfefOmC3xUHgTV6+/V
	0luLUcLeFvbikChaZMY3K3IAkEi6eKwucdpZNIcqjd8nlPnx2n2KNDCRrlCktMB13zYz/lt92Iv
	+48TBN+tL7mxSwNkMN1unIIbX9HsWJsr7oKPVn32XSkSuXyRjaw9fEYGHQWV8mofnhWSDd91bET
	SqgXENyHvkT4RFMqicVAvqx6ZElJwj1YsmwV9ojroKwj4UQkvn0cu4ysfzK0oDXyYaxa/nyrjbs
	0uJcaHWkQ9Sk0aC5eolyArvQv9zx/JoON4FTY/QzVSsgBCxhXWu7OZehlKSYpA43tB/Nf1VJxPK
	t9VHOap0HWA8wce5myR2tcb4MLZW/8cmJ8n29FoQ3jawNcYdXbsfI18ZYYbpf36CAZuzI6QN9Cf
	1rXuJWDg2YBKLi5/BNMxjI0189qa9Gi9NpnTGJhKttJZg
X-Received: by 2002:a05:6000:24c6:b0:4f1:532c:4823 with SMTP id ffacd0b85a97d-4f1532c4b4amr30872021f8f.11.1798660081234;
        Wed, 30 Dec 2026 11:48:01 -0800 (PST)
Received: from nixos ([2a0d:e487:6ef:7157:76c6:b8a2:cffe:8619])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm59248468f8f.26.2026.12.30.11.47.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:47:59 -0800 (PST)
From: Titouan Ameline de Cadeville <titouan.ameline@gmail.com>
To: netdev@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	keyrings@vger.kernel.org,
	David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: linux-kernel@vger.kernel.org,
	Wang Lei <wang840925@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	Steve French <stfrench@microsoft.com>,
	Thorsten Blum <blum@kernel.org>,
	BINAND Nicolas <nibi8z@proton.me>,
	Titouan Ameline de Cadeville <titouan.ameline@gmail.com>
Subject: [PATCH v3 1/2] keys, dns: reject dns_resolver keys not requested by the kernel
Date: Wed, 30 Dec 2026 20:47:42 +0100
Message-ID: <20261230194743.427843-2-titouan.ameline@gmail.com>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <20261230194743.427843-1-titouan.ameline@gmail.com>
References: <20261229001646.338502-1-titouan.ameline@gmail.com>
 <20261230194743.427843-1-titouan.ameline@gmail.com>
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

If you do a unprivileged process with a network namespace like with
unshare and then do

request_key(2) "dns_resolver", example.com

The DNS query will leave the namespace boundary with init_net which is
the initial network namespace and will resolver will be reachable.

It is because the problem is into request_key, there is a call to
key_alloc() that register the key with no ->vet_description()  and then
key_alloc call construct_key() that also let ->request_key be null so it
will let a unprivileged task create a key with the hostname it chooses and
the kernel then runs /sbin/request-key for resolving it which is a helper
and this helper is launched with a kernel worker tead which have the
initial network namespace. And so it takes the real dns done on its behalf
in init_net and read the result with keyctl.

The fix is for me adding .vet_description to key_type_dns_resolver, so
only  kernel own dns_resolver_cache credentials can create a key.

I also think that we should publish cache credentials before registering
the key type so the new vet_description cant observe a NULL cache
during module load. 

Fixes: 1a4240f4764a ("DNS: Separate out CIFS DNS Resolver code")
Reported-by: BINAND Nicolas <nibi8z@proton.me>
Signed-off-by: Titouan Ameline de Cadeville <titouan.ameline@gmail.com>
---
 net/dns_resolver/dns_key.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/net/dns_resolver/dns_key.c b/net/dns_resolver/dns_key.c
index c12bf47d6363..10a4a8dfa229 100644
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
@@ -345,10 +354,6 @@ static int __init init_dns_resolver(void)
 		goto failed_put_cred;
 	}
 
-	ret = register_key_type(&key_type_dns_resolver);
-	if (ret < 0)
-		goto failed_put_key;
-
 	/* instruct request_key() to use this special keyring as a cache for
 	 * the results it looks up */
 	set_bit(KEY_FLAG_ROOT_CAN_CLEAR, &keyring->flags);
@@ -356,10 +361,15 @@ static int __init init_dns_resolver(void)
 	cred->jit_keyring = KEY_REQKEY_DEFL_THREAD_KEYRING;
 	dns_resolver_cache = cred;
 
+	ret = register_key_type(&key_type_dns_resolver);
+	if (ret < 0)
+		goto failed_put_key;
+
 	kdebug("DNS resolver keyring: %d\n", key_serial(keyring));
 	return 0;
 
 failed_put_key:
+	dns_resolver_cache = NULL;
 	key_put(keyring);
 failed_put_cred:
 	put_cred(cred);
-- 
2.51.2


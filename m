Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660086;
	b=vM41e+XU0ysZP1NAADJogSOsL506n7aavF61+0i3dMZsWh5r2hikiO9kpqV1jhcfOi2e
	 5280daDf878+08yfvTVc/04Ixfvjp0qj6Y9VWRemLTMI6CxJ86befCE29W+proEmW6E+m
	 hjA2F5Wyhvor/UUZ5cYgO/1zuF30L/mf7bwWSLolPKSHGVB9QnoVpKIuBeyu7aWrAG/M6
	 8IdknxAUoIUpheEbMCKkWjfkCLUlrQZZv+d94tIBLkIjo8lYt2acUSacHFhqfFlWf2USt
	 s0jvel6eQ5rAy3WSWtuMBx5V3OZNAQ13QAN6cnATa8p2rp32HROk0UVM5utR1NfmfRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H3nvcGBa3Hei4vCxqLNKWPysgnlno+y6TL8EPgZVkrk=;
	b=eL+/t75rroR3cbMqpvo2r83YkHHdvz7G9rnMttN5TYIiIHEiKPRhOurb2SkWrcEJ+KFQ
	 9eNhUaNduoqNvD6NJa6I9ZTU0SFYVovcuR5KqEGF+0ipb0U/ycRLp0JMpmJwSLhg42r4l
	 H+WsaKw0TF3BGr2vypNaeZ92juSqbgzPS8THVB5QSbxwT5lL0PVJPcP8+x3Z7SR9zB5+d
	 d46fZ9eP2cHldMlvJAU8smv2b3YMLUtRfHG4fYILbIi+lmBbBg2DJWAKBVkT0ycPlayjG
	 nwJURKtz5ZcFiGRiYNvymEn/AMCPGHkkqLRRvrRCKQ5QhlqD1G/VU1XF6jUDnxhWvLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nU77djOx;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5400A606A68C
	for <linux-nfs@vger.kernel.org>; Wed, 30 Dec 2026 19:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5400A606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nU77djOx
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f1540b4945so2640697f8f.1
        for <linux-nfs@vger.kernel.org>; Wed, 30 Dec 2026 11:48:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660085; x=1799264885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H3nvcGBa3Hei4vCxqLNKWPysgnlno+y6TL8EPgZVkrk=;
        b=nU77djOxdjJLUiDvC1GQ1zIDxgRya5ltKswztrYImisWhMwXPmq4R0FNiNrwMGiNu7
         nfdHIyICvVYlbVg0PMC6pJ//580ieJKYK12Gd7hFCuPU2Tn979cqzIxclSAyO7yDO7fm
         47iA+BAhOOdgOlsMXxZZdQ5fF47xUvryuVxrHBejbcN0J+JfzXRffIekWwdg6fKlE5xX
         ijBjDR5RwE02k8yVoAjD569DawUk4e91bl4mPzlWQTa6stBqmA3appHVXA4iGWdoBiYC
         YjRHmsfcuLcsaieI7uSL0NiAH23JZZkvrqbFPSDhsvE81B7m5lVrSgCK/fAsx9H3ZCkb
         bBcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660085; x=1799264885;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H3nvcGBa3Hei4vCxqLNKWPysgnlno+y6TL8EPgZVkrk=;
        b=GFnEE4u8dDNCWfDeqxi1iFo4rawRkmlAhOAM7cPZvwz2AUYoCxiTbeYqogYezzrBqv
         IKnw7q+shPVGLYhCbIvkVIMNfNGgWY0MeoNhCS8QqGpfhZQPREku/qaA/tms1ywpwuyE
         felV/TvbH6fLzGM+ota44FGKuxA8NsVBynBNgvtTBjdiN8SOAtlvW0/x2eQ+747Hfd5E
         4TFUCwKIlXn5sh/lBUCR1gTId8f/4TUY0ulS+gW5DC24NhtDb8T75L7iOu8jqW4RaMHt
         ZGOfmSjkJt3yH2cdubQc3OChSpIFEprg5f7j+tW8ufAR+Ab6YK/WG1uSXfKUMba2DVIg
         7dzA==
X-Forwarded-Encrypted: i=1; AL+hErHKlFJEFse6T8Vz+PRRUt5M1kAbpdTsRhhyIUrIoZnwGwDrFOKZBz9uSKLclHQforvQIJfq36C5vJk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFnmSI9bMeq53yePNt9bERTJPS0VpOvBK8/OU+rMF/56Tkf93d
	lCoMohEBdjQMcFjVpbpSEvA1T7+SspQjIeCvicvinzXx1c4jm9Kxol7y
X-Gm-Gg: AZFdTZfHnKTkvAwl9pfuU1osCHVWF3L2+4t9UR1f3RjzWzPXpbFjVhK7/m98dP8xfWB
	Qow42UcJBH/Y+EwrT2BIBkP78E3YplDHhbJPU0aR7yfiROQu5GbcrK09raouHH2O99K1+s8QMVt
	VSs3eLbOdGJ4PAQ5Rb0eD2XYwdtjDDG6ztToEVejIb29v9s7aJmcQbYDyZ1XGHIOIefkBFPNHz2
	gTmntuQvJQj7NOtVf2DNAJqUjbq8BroZi6xyTd+bpujNUTXm8d3UO4nXdGpHIGwMhI6B67g2dcM
	wEmUmJ3k9upjuWEnFtAWsxPCctkGS2DbJLDkMHlhjgLBBHUs2WCmxLbu3Y+JCgHqIu9jCPF7HzF
	yQtpsxvCPDi2Fm2C5KK1DyczpXTlq07aqsPpthFMYI552ojkJQPBspiA4BaU4KlFDDhm3Bz3i3s
	fkzzSuMLCsjkUDmeUF9ApuNNNiTk5bcIlghIRT3q+WuDzVLClnWp0aXnhsvRif8ULO8vVvbiED4
	2GH0YZc7i9Yvmns3oDwRBopbxh7tkjztO0vKFC72/juyHx91T/bE2r34tHDtADcsF3U0de9b+kO
	r8U1hjzpDIRuRUXCjF2HdXSodZdeaDt46XSGY6qZ6rDew3DiYVA4/STAd81VftqnWwCyqbtQ9kY
	yBvJnhHogUt2np7gWlGHVURw63cJ/5Xp1Duaft5YP/MH6
X-Received: by 2002:a05:6000:471c:b0:4a7:b365:19df with SMTP id ffacd0b85a97d-4f00e0e021bmr50047787f8f.35.1798660084803;
        Wed, 30 Dec 2026 11:48:04 -0800 (PST)
Received: from nixos ([2a0d:e487:6ef:7157:76c6:b8a2:cffe:8619])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm59248468f8f.26.2026.12.30.11.48.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:48:04 -0800 (PST)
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
Subject: [PATCH v3 2/2] NFSv4: reject id_resolver keys not requested by the idmapper
Date: Wed, 30 Dec 2026 20:47:43 +0100
Message-ID: <20261230194743.427843-3-titouan.ameline@gmail.com>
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

The id_resolver key type has exactly the same shape as dns_resolver. No
vet_description() and no ->request_key(), so an unprivileged task can
create an id_resolver key with a description it chooses, and the kernel
runs /sbin/request-key for it.

This patch is more defense in depth of the same kind of patterns !

Did the same as first patch about publish cache credentials before 
registering the key type so the new vet_description cant observe a 
NULL cache during module load

Fixes: 955a857e0626 ("NFS: new idmapper")
Reported-by: BINAND Nicolas <nibi8z@proton.me>
Signed-off-by: Titouan Ameline de Cadeville <titouan.ameline@gmail.com>
---
 fs/nfs/nfs4idmap.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/fs/nfs/nfs4idmap.c b/fs/nfs/nfs4idmap.c
index f629c397557d..48507091ef13 100644
--- a/fs/nfs/nfs4idmap.c
+++ b/fs/nfs/nfs4idmap.c
@@ -183,8 +183,16 @@ static int nfs_map_numeric_to_string(__u32 id, char *buf, size_t buflen)
 	return snprintf(buf, buflen, "%u", id);
 }
 
+static int id_resolver_vet_description(const char *description)
+{
+	if (current_cred() != id_resolver_cache)
+		return -EPERM;
+	return 0;
+}
+
 static struct key_type key_type_id_resolver = {
 	.name		= "id_resolver",
+	.vet_description = id_resolver_vet_description,
 	.preparse	= user_preparse,
 	.free_preparse	= user_free_preparse,
 	.instantiate	= generic_key_instantiate,
@@ -217,6 +225,11 @@ int nfs_idmap_init(void)
 		goto failed_put_cred;
 	}
 
+	set_bit(KEY_FLAG_ROOT_CAN_CLEAR, &keyring->flags);
+	cred->thread_keyring = keyring;
+	cred->jit_keyring = KEY_REQKEY_DEFL_THREAD_KEYRING;
+	id_resolver_cache = cred;
+
 	ret = register_key_type(&key_type_id_resolver);
 	if (ret < 0)
 		goto failed_put_key;
@@ -225,15 +238,12 @@ int nfs_idmap_init(void)
 	if (ret < 0)
 		goto failed_reg_legacy;
 
-	set_bit(KEY_FLAG_ROOT_CAN_CLEAR, &keyring->flags);
-	cred->thread_keyring = keyring;
-	cred->jit_keyring = KEY_REQKEY_DEFL_THREAD_KEYRING;
-	id_resolver_cache = cred;
 	return 0;
 
 failed_reg_legacy:
 	unregister_key_type(&key_type_id_resolver);
 failed_put_key:
+	id_resolver_cache = NULL;
 	key_put(keyring);
 failed_put_cred:
 	put_cred(cred);
-- 
2.51.2


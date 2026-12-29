Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798502728;
	b=zq8OoQOK61z6O1Sy13PSKx+pcOfXFQ/lm0hJdugtJw4bkTcZPPsZUF40mpXzhx4P00SI
	 NNgVzkINO7oygpLtXZYKaBsnWVtsQiJ1nM9KmSN0vQgUDksRGfUzfR2Lo99Y/UvG6oCUq
	 5wiVllt+aN798RT5ECvlch4oP2JEwkR6H8eZ9D5YIE0eA9XAPJFZdSAX8ykkUnLch12+Z
	 M+iPBEwh1gkdli31cHpAJiJkoJUSQsvZ//ImWRkaBsohcExUviYzbcO31JYbKGVb2fOCF
	 I0AtIY9JvI80Q6sk1s1erkh1arBh9hWNsBdbvqRMtHPv91ULXbGEGxQaBAxlFtaThNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798502728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rPasmAT2k5pU5OusQ6nOzDPTKNak5+DXlaaogPuYTv0=;
	b=4UlUUcxdjl/vRLjzuvdCaueRM5uvd9SmBs4RCNUEjlzyV1zUsjn3jrtDSL0OY5y4LtDp
	 MEA+jcDyFZp0/L7cPsrI6+4gDxA3tB0wetiGJm5aueyBZydSUENfpwzDX5OXGGiNb5Nll
	 yJg9m9AIC09BU1KhFftLKSYkrWrh8fwcKBVjJAOxhVqmlPRHINX6TBLUdWGuzkyrJv3Qo
	 j55HsiNQJuMi8NMZij/e+cgMT+/cRL8vFIrBRiuacJSwwMjQMMeotakrOCElQqlUqyjN9
	 /5qdyrz15oDh7YN8+LxEtWLOOZHK1cfmMbzeFcx1Ws+e6mcjTT8GgdIKzAF18rY73hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R9eeAapS;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02FF2606A684
	for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 00:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02FF2606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R9eeAapS
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so46691065e9.3
        for <linux-nfs@vger.kernel.org>; Mon, 28 Dec 2026 16:05:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798502726; x=1799107526; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rPasmAT2k5pU5OusQ6nOzDPTKNak5+DXlaaogPuYTv0=;
        b=R9eeAapSo/H80ZsJZu35pEkdcwW3szkZ+i7ktd4qt7wSWX2q9gmjXwk2m5YzqAoAyY
         hSRvJWJCUrVEemIyZLZ8hpiYFfhClr+qTph10ROMtykSuqtvIPmCekL5AJsDqNdk/DAT
         k/6QGuaO1FzSjcyfxYV187pjX4aGjQZnWZTtVFrq+St78h8EoE3/PVG7oWDbKciLk97c
         uh1Kr1eDUKj91AsP6XKCMtny4qZZNLtHkFScqDkt8sl8b3zre2dqmBqbmjf3kBvuELBK
         foy89WSDbA1xEgZg7Yrx13WnxVe7wOX9fhdlh/Ednc25bIJoepzXGdnObHn316bWuKkl
         jRAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798502726; x=1799107526;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rPasmAT2k5pU5OusQ6nOzDPTKNak5+DXlaaogPuYTv0=;
        b=AzECgwmd5gp3N/ePN0Vvm+CXhl9SNNAqFZxkYh86BlEAaW/6U2ZBKDLBXxqQ43s+4l
         bBA3mLHgQfBURvxbZK76PqlfnycXA6LUlwHiZhAwjXocA6s/eABKKZZKu3ndm8RMdbXE
         l2507DV8OrSOlWhKeAhdQiFX/B4q4E+b6IGEt63SEpRcz4ivS40GoZLpunVLZRa+CsKT
         t6IoHFBlwNc58f+MBFTS9EBmNsKSGihnpBFeLPoblmsTYtbM5CXCG8qOgWfbF3n70dj3
         TSk3HVh1DZKk9/TLqUQVuHtwJCWVBGS3h7mOu/zjXashXjNj0s/u+LQng1YxH7kw7U9t
         IAGQ==
X-Forwarded-Encrypted: i=1; AL+hErEoVMFj1u4980acmBf7RBFkppypieK5a2DH9FnfvqZXjqOat1tldQw2fq8iz/gXUp9ZOJEBKtkEBOY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1OLOQTv7Q9SODLQVpu/pQmEcOc3BBLUCd6+SxeWoIOTTC5aDK
	Nk8AZlLv4gfUj/dmj9odaprLdUH8TMFFemhcVrW3nYRE0v5qW7gbX5qP
X-Gm-Gg: AZFdTZflCcke0ENq5KHU3mM5FS9y1o3louBDXudC0+sD+rl9dlkzkYS8feRs+g2iUKT
	6GGwO1w187VDBcYcwaroDCVWu6MJiEDweN9OcRkQW4GiIzhMFzm4Yw2e34slN8hEbGrOssziCEx
	upSb5qQal3Rnmm+Yv/wBQ+yZkWXjYbXFNSnZ/HtuhnzdVqt2lL3ZJnVtZyNb3AGunfgSfnEVJZf
	DjugqqJrCIJleSSHhN7xnoKnMd7GgvdmdZ8byQX3+pylbh1xe4Ubo50ltkhIF798lKm7NtNFj98
	3AxGhnbd2R7gOhfjxOYOmkSbDhZ+QZTeFZXU+S6h1WCEFWS+Vd6P5Sh+gIjjzvKflW3D2uDJwTK
	GWOkgkNqikjMg74eHofMVT9NOD3kIsPNBcfJrcH0+d2HwpNBr9bYAPZZc3d5PIM6O/ZzDKmrglt
	Eqny6zNvqX16ut+vKnyFwXGKi0QgpAyHCY0YqnoraunoC6+Eftj/xkfl0NLny7rVEq76Foc/evw
	3f3fIkuar1T6ny/+x9u4DagGU0+SmXOzyse3WSW6cqjPtm1PIAgGu1c9+c6fF8Xlqw2D7ehoxD8
	MSMJGuQ3U8nAYFWOTRzUyYKlQkUbcAh7WyR6qGrPYjNEQmT40AltKeCd6OdxF9vTN5zPtplmUhN
	5E1ME4H2HUa9Ik1gr3kz75iBLQe0ooDPxrBO2NyMwnkavTrVP3pUXbovej9WrDb65/+4=
X-Received: by 2002:a05:600d:1c:b0:4bd:c31d:ba4a with SMTP id 5b1f17b1804b1-4bdcf85c60dmr247267115e9.2.1798502726260;
        Mon, 28 Dec 2026 16:05:26 -0800 (PST)
Received: from nixos ([2a0d:e487:147e:96aa:d701:3718:7108:e89d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm510940235e9.3.2026.12.28.16.05.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 16:05:25 -0800 (PST)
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
Subject: [PATCH 2/2] NFSv4: reject id_resolver keys not requested by the idmapper
Date: Tue, 29 Dec 2026 01:03:10 +0100
Message-ID: <20261229000331.333645-2-titouan.ameline@gmail.com>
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

id_resolver keys carry ID mapping results for the NFS client, which
requests them while using the private id_resolver_cache credentials.
Nothing stops userspace from creating keys of this type itself, and
request_key(2) then has /sbin/request-key run the idmap handler for a
string chosen by the caller, for the same reason described in the
preceding dns_resolver commit: no ->vet_description() hook rejects
callers other than the NFS client itself.

Add one, following the same pattern.  Unlike dns_resolver, no network
reachability from an isolated namespace has been demonstrated through
this specific path; this is included as defense in depth against the
same unauthenticated-upcall shape, not as an independently confirmed
namespace escape.

The id_legacy type is left alone: it has its own ->request_key() and
never runs /sbin/request-key.

This is visible to userspace: request_key(2) and add_key(2) can no longer
create id_resolver keys, even with CAP_SYS_ADMIN, and fail with EPERM.

Fixes: 955a857e0626 ("NFS: new idmapper")
Reported-by: BINAND Nicolas <nibi8z@proton.me>
---
 fs/nfs/nfs4idmap.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/nfs/nfs4idmap.c b/fs/nfs/nfs4idmap.c
index f629c397557d..807482be140f 100644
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
-- 
2.51.2


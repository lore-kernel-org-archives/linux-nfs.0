Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795974651;
	b=IytddSVCTF+VG131nkWszHRFpqPnx3a3t1OJnSV5TT9gH3fOI26X8PVPUl/KzgFF1/Yn
	 aQ8XSWUh89oHKArRh7Sc0A9P8fbRhN8XcdoxK1rgv5jT4LECxutC45E4c7O6ZDLnydWBG
	 ReDqZXLD+aXVnuj9j/vryqBDQd+1KgG1XZvLgkBGi7K4ke0ZE/whWRKiHcZaLHjAXY2Zz
	 QI+luk5Zu+kFXmFuo7Q0MI65SrfIi4h3GwkK7HMOlJyFbAucawUYy0m4SyHzelBvL8MPE
	 kkG83xHhCuNak3Oo1tPKx8fLHWyZDLBOCnnH6f39oZkSrAaj1OX7BeCHfMQVyf/FQHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KpNz6n7cuQySkyOVTm3JjT6IziuXTngYertWKTKxDOE=;
	b=yd2GOCfj3JQSOzw5O9oGfbwGKfmvuchX5ndAqN7gL4iAk99gl/X+M/v+UonK6EK+s7J+
	 K/uyzQnuD09LXSENB1iLZmPQc2a8joCJHn9XhZ4C6T5gdgAWVkhqTZZlBj/VBcF2UDIlH
	 oSSR5rb5G9oWCkchq7aHmom7ekyguPM9+RJvntGlziQAfDOenIxNctocZ8tl6g01BQ9sP
	 l2o97XVqtGa9Kos0Hk3nXFFugkFpk5ee0s5I9g78W54JhfrgLDNAcU2YCc35zy2lF7SDQ
	 d/vOH4/XkjsC6PoaltefsZ3Tj4CAKzuvy3RTZlk8PnHHIpIb3HrT3/xm1g0+2VNQJ/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=bNmfiowp;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7492D606A33F
	for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 17:50:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7492D606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=bNmfiowp
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-385c497bf94so12001333eec.1
        for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 09:50:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1795974650; x=1796579450; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KpNz6n7cuQySkyOVTm3JjT6IziuXTngYertWKTKxDOE=;
        b=bNmfiowpT6qlBL372Z2xkFE+vSkyA2PGSxxbNu3i3YZMRRU6ec+TYYAddeJYwppf37
         NF2DGEvGQplQ2jI3lh7oMS0f0BrkOpA7ncH9kd/gYAmtlJKz1lEl1bA2QaUQKuGpt2RJ
         Mo24xQ8UdxnGIMB7SARg9cenAam9HwH6ZjJo0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795974650; x=1796579450;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KpNz6n7cuQySkyOVTm3JjT6IziuXTngYertWKTKxDOE=;
        b=hPoZ3Gv6hrcaeirPZe/Grx6jp/BC26mD3tV3a+ONm2M5HKS3fAzlz05biX5HAc19V+
         DUfYfO0TjLekS3ompCdyZDZhcy2ZOjBofIbwMV8Is+DgJbmlExL8HVc3apm64jfBRiM4
         X9rLziDt/OBlpouXHcHzwsNtrwyqwrDTNmxu93upSCFcN3mo4SQfCrOXrtnmOOi1LJ/G
         YHq6GYnpF3l/sUThR9JmbaKwVEJ7cPgrdgYJk+BZfl96fvitnDs4478oULeTbsC/tXh3
         /kSrz56G2KDhQu8a31oO769GMrMcAY3cg6D+/115xFclP6avB+oJr5FT6oEy4YZCUrWk
         M8/Q==
X-Forwarded-Encrypted: i=1; AL+hErF+iMPorOQ/KkQe3i+R4L/v8BjHz4tvjsNQQBim6oUJCc5OrXHC46aCyuP8KlFgvQOFwZOaNYMKQvw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9JI2zfnWONeq8IJslKKsUwQYZ/SGG5gueW6jRsxM2MUyehdbCg
	7aj16r7DUVCRMeLUOUqHzI1NvEQYdsMQtgFqpDlqNM+YHf4vr8f5PBTypipi849p4Eo=
X-Gm-Gg: AZFdTZdvMOWTMjdNWMEL99frRikiUiiwrSZu0rooAaNwHgP787Qe2L2Bs+/+RGkItAy
	ADrj7ThhzSyoo49d+bcH4ugTpw3NpQh62LStebuH4qqY//So9/5pJtJsEhlGFy7e0HJv7ZupfGf
	SoUMqUf92Xjs2VZ+sukMuyCDR9L60CGt3xNPxODWahdZGHKlIPyIeLsio8QvX4hrYt6ZTQr9iTX
	b9U4dFPl2PX/nGg6fmJNdYPRywSW1JC2Wg4LKDmFVnyt3PrmdbfN9QZ+IvS3GT06i+mmJo8tXhu
	dXCpVCskkKVn85YDpjOyjn4/QWKTBDrWtYoZ7a1fqZmw9VtxI3sjlGwiINLjsAV3AGclBoE9zid
	3/jannDW35HwGSJhk4CuFLHEg+Wn39ed58FWw8RwN4qr+A7DpBfzsa4tuPEMPQ2Xm6u37+8/jmv
	n6CXAK8kQTMDtnQSKclyMxrfjzIjICDZzUz6/VAMsZmp5lICNhOuNMiW9VZlB1TDkGkLxGCxeSc
	fswLGAzqAxRpvmHGc0c/rZHeJfSp54SJtwo9mXHWr/dxzoZ72ZUIeb5OGnIEyVbSuJI6efk1wZi
	ZYTapM19TiLi3xI07xPc3n3CTZ9DRRwPhKJcG5Mh3h6hj9EFIs7z53JN1c/Yig7vTrVB5kC8xUp
	i0jZP6RVmTobisOe6lEqife1Hy+vXCB/lta+YUuqYl9t4r+2YVi9VduSUK8EczDfhERa3H/G/eP
	l5l3xMzVtmgQ==
X-Received: by 2002:a05:7300:c00f:10b0:384:bc32:fe6b with SMTP id 5a478bee46e88-3856e63b194mr35770211eec.13.1795974650517;
        Sun, 29 Nov 2026 09:50:50 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm35681030eec.2.2026.11.29.09.50.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 09:50:50 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	linux-nfs@vger.kernel.org
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH v2 1/3] SUNRPC: name a listener socket before publishing its transport
Date: Sun, 29 Nov 2026 23:20:39 +0530
Message-Id: <20261129175041.1907678-2-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261129175041.1907678-1-piyus@iiitd.ac.in>
References: <20261129175041.1907678-1-piyus@iiitd.ac.in>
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

svc_addsock() publishes the new transport and then reads it back:

	svc_add_new_perm_xprt(serv, &svsk->sk_xprt);
	return svc_one_sock_name(svsk, name_return, len);

svc_add_new_perm_xprt() puts the transport on sv_permsocks and clears
XPT_BUSY, so an nfsd thread can pick it up immediately.  The socket need
not be connected: an unbound AF_INET SOCK_STREAM descriptor passes every
check here, and for such a socket svc_tcp_init() has already called
svc_xprt_deferred_close(), because sk_state is neither TCP_SYN_RECV nor
TCP_ESTABLISHED.  XPT_CLOSE is set before the transport is visible, so
the dequeuing thread deletes it at once and drops the list reference -
the only one a new transport holds.  The svc_sock is freed before
svc_add_new_perm_xprt() has returned, and svc_one_sock_name() reads
svsk->sk_sk out of it:

  BUG: KASAN: slab-use-after-free in svc_one_sock_name+0x23/0x150
  Read of size 8 at addr ffff888026d502c0 by task repro/9512
   svc_one_sock_name+0x23/0x150
   svc_addsock+0x38d/0x3a0
   write_ports+0x608/0x9e0
   vfs_write+0x218/0x810

  Freed by task 9512:
   kfree+0x1c9/0x660
   svc_xprt_put+0x398/0x540
   svc_addsock+0x37b/0x3a0

Same task and the same write(2): the free is at svc_addsock+0x37b and
the read at +0x38d.  It is reached by writing a descriptor number to
/proc/fs/nfsd/portlist.

Format the name before publishing, while this thread still owns the
transport.  Nothing between the two statements changes what
svc_one_sock_name() prints, and the transport is still published when the
name does not fit, as before.

Over 500 attempts on v7.4-rc4-00571-g9437ee8b6cf6 with KASAN and
kasan_multi_shot, 483 of them accepted, this fired 29 times.  With the
patch, 490 accepted attempts produced no report.

We found this with a syzkaller-based fuzzing harness driven by an AI tool.

Fixes: b41b66d63c73 ("[PATCH] knfsd: allow sockets to be passed to nfsd via 'portlist'")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
 net/sunrpc/svcsock.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/sunrpc/svcsock.c b/net/sunrpc/svcsock.c
index 498c5096eef9..17116b188db1 100644
--- a/net/sunrpc/svcsock.c
+++ b/net/sunrpc/svcsock.c
@@ -1660,8 +1660,10 @@ int svc_addsock(struct svc_serv *serv, struct net *net, const int fd,
 	if (salen >= 0)
 		svc_xprt_set_local(&svsk->sk_xprt, sin, salen);
 	svsk->sk_xprt.xpt_cred = get_cred(cred);
+	/* svc_add_new_perm_xprt() drops this thread's only reference */
+	err = svc_one_sock_name(svsk, name_return, len);
 	svc_add_new_perm_xprt(serv, &svsk->sk_xprt);
-	return svc_one_sock_name(svsk, name_return, len);
+	return err;
 out:
 	sockfd_put(so);
 	return err;

base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48

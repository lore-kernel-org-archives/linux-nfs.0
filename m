Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035945;
	b=cC0sgsbfkBBAmUDGD8AHtp/ek0YUUzesu6Qxv5hoq2M3IN7y0QiVR8dTYy3IUG8d86HS
	 s+Q84lxgxUENRqvdovhFofNxlfcNhR84KuEg6Wiaa+JvTbu9YcJsXNj2TVxN5nVIj5XxK
	 hKuRHPfKnjV7dGiW7+rMKojKydSkB/6DG24fEDFnEphlKmknlT5thJ5tImHnS08K5eyC9
	 xFHmxu2AcZeOpmx1Yyo8KrJSFj7YhQr8yn1AoXGi/FIxo6b4aet6nUuDrH+foMP8904yi
	 5ajEGboi7JGX4H1puvqDVeTUlwRtc22TTgAIrrXZ1/4BQ1nrPcneN10SW/YydXLrRPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OuetpvJEYSgM01iwPjWNTzB6IDoRiEpm/yXJjNx28/E=;
	b=X8N5mFYRF9WYaDfgHzw8L57ROQoD19CZweZJDBGEeVuv38jk0SeyU+pdkVk6gyQB6nkP
	 ZUzLaiz9cARgHji9lSRm65x8iRqkUxaVr2s6qXx9WnfclWlSV4usOaynMb3JyzZW/xwi/
	 PcmsRVj17J0pRoNv+C6PwuNniAEU4P7rItDnmikjDH4BjTsLDY6zZxN79VhVl1DDAciRv
	 JQb7GwXo1geblXr32kZIjOJkvNxSrff6eMKx8EH/L+y0zZTz/aERqc3wDIjSYOesdjjT7
	 P8+t9u+2oaAzoZKPjCrfz0Hx8YZNSOAeiCY8lZ7e3yUAAzl0n+UQLFJnnX2fvwUmMXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y9r6mthd;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3A52606A325
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 10:52:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3A52606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y9r6mthd
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so11702087a12.0
        for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 02:52:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796035943; x=1796640743; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OuetpvJEYSgM01iwPjWNTzB6IDoRiEpm/yXJjNx28/E=;
        b=y9r6mthdjFFNzv5oa6+sRPsxTT4FyMRX3uIhx8Ksz8hHYaI6l20k8E0OMvihSJook5
         kKkt9RXoSn7W9XrtsV9ZgUppACuLPJItp9fISkV9BRmp5bl3vtf6o+qs7DWHsp0GIBwk
         AEjxNGSrAiwgm7R0pFR79GOVDpSgh2H0SSvSc4bw4sqKfmid5DZuuM+g4uhxQi22jjE1
         2tLkCNv5+CLCoAn2pr9maYT8nUlBz0HiXnLgNNBrflrf/K+GEUn4j6/Ie6J2aPMzDyFr
         XhKkG6uM6Mg4NvUR9omoBvh4QOh6pqUexYcZGC/CCS/K+H7Ikur9q27QVcST4jG4+YlL
         lxPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035943; x=1796640743;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OuetpvJEYSgM01iwPjWNTzB6IDoRiEpm/yXJjNx28/E=;
        b=IBkarODeBElwxmnNX70E8acZVKGE21HpGwMao1GqHR580BBD6fFQHBtp/3PsEQQ1ll
         PECT2oyPizwMor68BoaEgM3f4M4vdwaRMB2T5PPxNmMiKOycEXMSGalIXWP5JSRHNqDT
         Zwvidh730h+QRtqiGCLoe2lkPFrA3Pe9Uk+WlWSMSvyH7L3zIwBWeRgTdMwsPXC7mGal
         PkAtDI5xKnjcNcXADUU81ACNUSbnyWNEglIEonvMyb5bLMg0W4zkXz/xwfkUO9C77vBV
         wCAMOjeCtNPO43XYTtwm1DXdBd321epCobXK7nmN2mgj9JvAVvcEVqZoafdBelkW4Cqq
         e2Cw==
X-Gm-Message-State: APuU4Z+err45hGXtkhqNp5Ntxni39KqLRqz5z5TCaUG6ATg6FUBp61Ha
	HUrUUAbXg9eN24WktcNbMagI5LRCD1Jm0FdaOdUn7JDnv60IW2t1WIxC
X-Gm-Gg: AZFdTZfAHednrZUeSTd7OrU3Mr2JH6q/lMn9f2DUZh94WeRmGl7lbS7/xrb6ZzNFXWp
	VXwRtiWNQRxZnASMaKHAAG3Ofb9RzLvwILxaHqpR5+6Z5UtIYMvyf2eP32wppga7gY/FNCaKZJx
	Ek7YfmqTknpi2XonhHzx1NibJZwp+cIIX5mT2YeU9F3g1MNrDurTsBfkEEVZ9q2Xy+j4s0Hojzu
	u1hnxvX6hSUPKvKbgghq4Nr5+QoQ/4xs2zqVQ9YbZfp33nPn7Gv3V8cyMIfY32qlA8CWhMIOX6v
	td/yBYJaXIwaWeLij95XyCE3k/hCk9Yu98B9Vj3d99pnkVzx8BB0MzkGsrOUxQpyLSzO9v9fp3Y
	MgkPpDk0shYCGVzoQjJ2h/1KtUS5BCTUB1qepwWEUOhEMkKsgOY9pVbwTafJ6AJi8v/etF4gane
	cLrn0JHHHIqUjqIFtswTxc+CkPlfdTrVyhbqpNl+7Hi6bBSeTA2Z1QCUq9ALAXH/s5Xsg+lXUBU
	bpGSWEUXk3GBkNRZU7/9OGeO0WYhiQ3f8Upqr6ar1dq9/BoT4yIR6aYXO1v1sOCNWVB/+dIeOqn
	zHivYN9VFYYLT/5T6lAeobe0H/YzkavT6aQJrTysLVBuXuTEmkR+0i84+dHhZapcsGy4x9VvKgT
	Khz1Tz5I=
X-Received: by 2002:a05:6402:b81:b0:6bb:1309:f0b6 with SMTP id 4fb4d7f45d1cf-6bb1309f175mr10164711a12.1.1796035942888;
        Mon, 30 Nov 2026 02:52:22 -0800 (PST)
Received: from docker-desktop (host-145-14-240-255.wtvk.pl. [145.14.240.255])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba9b131d3bsm11334679a12.34.2026.11.30.02.52.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:52:22 -0800 (PST)
From: Marcin Krystianc <marcin.krystianc@gmail.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org,
	Marcin Krystianc <marcin.krystianc@gmail.com>
Subject: [PATCH] SUNRPC: remove redundant tk_action updates in rpc_decode_header()
Date: Mon, 30 Nov 2026 10:52:09 +0000
Message-ID: <20261130105209.1952859-1-marcin.krystianc@gmail.com>
X-Mailer: git-send-email 2.51.0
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

rpc_decode_header() sets tk_action to call_encode before it returns
-EAGAIN, on the out_garbage path and for AUTH_BADCRED or AUTH_BADVERF.
Its only caller, call_decode(), sets tk_action to call_encode again in
its -EAGAIN case, and nothing reads tk_action in between.

The assignment in call_decode() was added by commit cea57789e408
("SUNRPC: Clean up"). The one path that returned -EAGAIN with a
different tk_action was given its own return value, -EKEYREJECTED, by
commit 7987b694ade8 ("SUNRPC: Fix a use after free when a server
rejects the RPCSEC_GSS credential"). Since then the two assignments in
rpc_decode_header() have had no effect.

No functional change.

Signed-off-by: Marcin Krystianc <marcin.krystianc@gmail.com>
---
diff --git a/net/sunrpc/clnt.c b/net/sunrpc/clnt.c
--- a/net/sunrpc/clnt.c
+++ b/net/sunrpc/clnt.c
@@ -2838,7 +2838,6 @@ out_garbage:
 	clnt->cl_stats->rpcgarbage++;
 	if (task->tk_garb_retry) {
 		task->tk_garb_retry--;
-		task->tk_action = call_encode;
 		return -EAGAIN;
 	}
 out_err:
@@ -2904,7 +2903,6 @@ out_msg_denied:
 			break;
 		task->tk_garb_retry--;
 		trace_rpc__bad_creds(task);
-		task->tk_action = call_encode;
 		return -EAGAIN;
 	case rpc_autherr_tooweak:
 		trace_rpc__auth_tooweak(task);

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379117;
	b=ghGUHq8bFvKrt/R/D5+SHEbfJrlc5KuWFO/XsSVE5nDLATvi3PYM0+btY41Ps2qZsnuY
	 7EywD+GTtJKwlP8vao3zW9PWGhS8Dv6tZkBC7YjwhfZEloR1+68/rRAR6rwbmcPAB9G32
	 EW3d8y0C9sqhNFABU0zOd3DJ2hCtklWUrpgtKedegGsmI1k6BgReaEBl7jfQws631sayQ
	 LL3BC6pQ77fRr6+JAuPegpBn+SCUisQpkT+5sNhBBMJV7qL71+GYu/ZZMJ9pnjI/EpGL2
	 aOWi75lhxCyW9XTeRGCETWUMQUEre5/9pPqmfpHAkN9c1E+5E0pIpgglQZWfF9xY+hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1M2q0sL9LUm7v8sK0fC/IW0M0vCBUTFHAyCN4X1rbV8=;
	b=eJSALJjtXTpAqakaPClZHDVGVxjaM2/NWAVIPqoW5U8qABxuUcKDQg7kr2K8Rde6iJBc
	 lrp1K/hFiwbY4n2uhzR/BhjDSWvCh3m6hFip49bk89xFPnIFqv+UcHvkczaEmTdEm8UIv
	 xOskqUUPf22SH/jU5TGSNc5qrWUz1POVtZHDJI3Guotb4iZfS0BwCmPJA6fUS90I2JnTg
	 aNpzXPv/5hl77kAg0fj/e4xwpQxPNfmFk1j1Nps8YjqJKTdQmwTGVf4l0UBJjKbuprTU8
	 xu3jM7fGugXOzxC66RuC7mwGB3Ls58A94g99mJmkGfJXi5AappTLWZekJQneLTK43xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=HFvnVrG3;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD538606A322
	for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 23:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD538606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=HFvnVrG3
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a2761c69fbso2442517c88.0
        for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 15:58:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797379116; x=1797983916; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1M2q0sL9LUm7v8sK0fC/IW0M0vCBUTFHAyCN4X1rbV8=;
        b=HFvnVrG3H064zBlzVFQn/1uWBBYl4vx4lpE2j3RsTEi9wdZ2VUFh7M1Hroy+zTfWot
         ayUopRTbU5NkHrUMvYue09x1bCD5uRP69/+nnLo+tAgndH/TtADxEcVwa5f6EFiNtF/B
         CYrgXgHkUoggrB4nuytuXuq2/iCBjWd7snxpslqv7jt0nHn27ck+mE77jNw7rWAxSvr1
         YPjBGlf+Hl7LaH5jBCnhewaqe07QOQ56JIguLBMAgSl3QMmyko1tl6kL5ltZbvr3/sVx
         3g68xjyxmbwXtZY3XV1CedI2BTe7n6HXHB8FT0E34Lq0v1VxXo9DEupTJRjpT4iKrNDI
         0oQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379116; x=1797983916;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1M2q0sL9LUm7v8sK0fC/IW0M0vCBUTFHAyCN4X1rbV8=;
        b=lEsTL8YDBxXZhO7loc82d80tTbA/g7eFgp++jE+qEHjt/cm2J9gfukjXAIoMiCBjEQ
         vo72jfa+w5J1TEl41X4Fn9z9c+/h5OasoWQU4X7PJFA2WA8pVU2TIz7payPdOpnplwW5
         rxWvp3qvAdNnD3mkJtrXjtQHwd/nIbUA08tphk3cl1qymJ/oAd6vA4l2cX1qob6kMgah
         Ahaz24NP5oYT4WpapHv5P7HeFb/7OSzPYMH+5hl+ORkIUougyueFo1Dr4s/xBzB2SVT5
         EZWAdpcVDl6OrdJXXnsDwhx0bDUk5SCU4eon6W5Wvq2KJnCevtP2/MbdI8kZarJY3It6
         ibUQ==
X-Gm-Message-State: AB4q+uHjIjzITR6EtS7DMWZQD3BxFHjCNVJ8WsHD7GoWxvcdYGA3ToFx
	iReByvNysoP6gjDThNU6aH6qwHH13hZaxSuMlyHlla86WPbgbKZivJYCn32vSmwYxCjQ6XEfmzB
	W9z+27IqQEcFNvFKX7R/IVMckDioQHvP0G46clZqIM/pEZSWdHFJNeLfrasH1suQqbCE3Xt+zQM
	WS4jgnISo29YtLlZUys3dvN+ktyqD9xxAd+oX7D8TQmEOCqAYl2Q==
X-Gm-Gg: AZFdTZeJHfXViHFt2kFfK/fjZP+s+XxkN9f6ikulVl8/HrATxUhX6ax9hfEGA46mPM/
	+wRYcP8ZEpAO00frJGFZb0ux9nf3G79cghxFEMQJAZOVKkz38m0UQFgbPPcedlxEmmb8XAowchG
	fJpc7Bx4pPFQ0Z0gV4Ckj/TRlS2VMHAuh5qFu8V9rmU6JS+VX6eyRZkw7EszEdUYbhcLb+EbinR
	0bZ6lcEFHl295YRqTWcdak5MkxWGDMoSW+aG1nDblySG1t271gZBlbVWPhlJdjhXrisLbKgxxZ/
	jrEqDpsZrdNNJU4x34zI+fVhwpxzltDdlEYf/+rBDPZtMaeSUgFQ5pxFMMcPvuQw/o99qmBTa5j
	qB339G4WPtA5CMo9DCTTf5TSpxAcVG2PqtCnsrAZibHrGML/kX7DvlnQUxQBnwQHmXN2/CnxmX1
	ce5HynB7yAv2ogpVzNDW+rVfL6VWe1GDscCgZL2diEqKq9khv5G/UvT7qTh5UlkB27JRjWrpVNA
	8tH9QJvLQQEJ1u7Z0wPqX3C8QUqv4SIYfsD168UDGDIQfCQpkZsVhLk8poiKU81eBvYDUoq/os1
	hLFk3/xsE/AcLMTgbVB4i/2AejsTRE5kTY2pMw34B3DB2ESuitTrt5fE3NG0XaD2nsRkAayUetO
	bygM=
X-Received: by 2002:a05:7300:4352:b0:389:c26b:7cd2 with SMTP id 5a478bee46e88-38a546f0b49mr1268262eec.28.1797379113984;
        Tue, 15 Dec 2026 15:58:33 -0800 (PST)
Received: from irdv-lubao.dev.purestorage.com ([208.88.158.128])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm8262640eec.1.2026.12.15.15.58.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:58:33 -0800 (PST)
From: Lucheng Bao <lubao@everpuredata.com>
To: linux-nfs@vger.kernel.org,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	tmenninger@everpuredata.com,
	jcurley@everpuredata.com,
	Lucheng Bao <lubao@everpuredata.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 3/3] NFSv4/pNFS: defer LAYOUTRETURN after an unsuccessful OLD_STATEID refresh
Date: Tue, 15 Dec 2026 23:58:17 +0000
Message-Id: <20261215235817.1045228-4-lubao@everpuredata.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215235817.1045228-1-lubao@everpuredata.com>
References: <20261215235817.1045228-1-lubao@everpuredata.com>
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

Commit c16467dc03db ("pnfs: Fix handling of NFS4ERR_OLD_STATEID replies
to layoutreturn") made stateid refresh fail while newer layout segments
remain busy. The standalone LAYOUTRETURN handler still treats this as a
completed return, potentially discarding a pending LAYOUTCOMMIT.

Set rpc_status to -EAGAIN before the existing completion handling so the
release callback defers the return for a live inode. Leave successful
refreshes and inode-teardown behavior unchanged.

On 6.8.0, this change applies without commit bbbff6d5edd1 ("NFSv4/pNFS:
Retry the layout return later in case of a timeout or reboot"), but that
commit and its prerequisites are required for the deferred-release
behavior.

Fixes: c16467dc03db ("pnfs: Fix handling of NFS4ERR_OLD_STATEID replies to layoutreturn")
Cc: stable@vger.kernel.org # See commit message for prerequisites
Signed-off-by: Lucheng Bao <lubao@everpuredata.com>
---

Notes:
    v2: no changes.

 fs/nfs/nfs4proc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
index bd2f43b6d772..8af2a56282ca 100644
--- a/fs/nfs/nfs4proc.c
+++ b/fs/nfs/nfs4proc.c
@@ -9898,6 +9898,7 @@ static void nfs4_layoutreturn_done(struct rpc_task *task, void *calldata)
 					&lrp->args.range,
 					lrp->args.inode))
 			goto out_restart;
+		lrp->rpc_status = -EAGAIN;
 		fallthrough;
 	default:
 		task->tk_status = 0;
-- 
2.34.1


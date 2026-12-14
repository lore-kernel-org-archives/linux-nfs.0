Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282132;
	b=AqEaV8fcAqqSnzj9err9jOQyTjfCUdRHXm4o6SZbc9gY+TZddDC5MREmooIa5SXnFtuX
	 WQy66I/qJ9/ZhrGP76eun6Dgi+Fv7oYj/OLqVoY4P/lT7lRNFRc8SLeM2S592+sQZ5Yzo
	 0J8zTq260ftB/BpkkJKkiTB+igXdcOhpNL5Ft2pYXIuMkOpC70/u4NOZqLyBW1UT/DYEZ
	 Cu0ggnTM5IKpaA5SmE28HNojclNKiabtoktNvJlL5ud5dBxGbLez+DhutsUECK1/JuMct
	 r9W1hdkLxWltLUx58/1aRn9VWSFG6ED8XukaN68qbhh79YNeRdVwbWC2eOhFTvG8kRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=OXUHOfbMb48vGF6Fz8lty2Kbjqw/PcPEXgl2/civiJo=;
	b=fjXym6Vt+1lKy008tVqjyN9VmhOVRDsNElsKHd5gufoPcMN4eGF9HtGLfw2z4S0pMJAh
	 cmC62f51i4gcK/Try7ee1spFM1klflABaQtlMtwyeU0ecFyUEvddLlegfMA0ZAN0xaCCr
	 UILuLA5WuBSW6NUF7+Ybvpwg9yT5SmE61nN9F5IIc6yqAuAhPY7VxlGvAVaP74vW31Zfs
	 VbhoryQqpTx+MfOTPEciYiF6N6q1Z+FC+tLytsQK1PfH03s2558rCPLH+kq2Yao6XHeLt
	 MvJ1tl5fXup0QytXVPanQFQvWrui+5JhnQUp+odH+upUAv81XWursyWVHLvYoMykV5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=c0oVsJzG;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E9D5606A327
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 21:02:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E9D5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=c0oVsJzG
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so305609a91.0
        for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 13:02:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797282132; x=1797886932; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OXUHOfbMb48vGF6Fz8lty2Kbjqw/PcPEXgl2/civiJo=;
        b=c0oVsJzG6E+1k6BJX/uIVeeyE+PAYPafQYdEnTryPrQZ8gmjkJYPnkdCuJixwS9Y5y
         IsBS2ldd/8vBpTsj7qRrhvTSHcCI9zjc30PXnQy2C39IgSKbbC2ZGnaCpObQZYQAOg39
         +MGF2nvbJitTvr6zQAqn3G0X1CzLaVmr5owbzvQRem4SpnNPw4A82h4xpDFw3rp4Qfpa
         GHDcz2vnEm4kA5AOJ9bZANJXDE3W0QZoo1m3VbtPYUGUA5xuOYWuPf/QC92HPbDv9K4c
         zuUFt/KkVJf4aChtXuIJfz/s7XCU+u/uMXkZxA7qYNSqfwWDE8PStGdbvyDt6gG6andj
         jspg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282132; x=1797886932;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OXUHOfbMb48vGF6Fz8lty2Kbjqw/PcPEXgl2/civiJo=;
        b=gs1MnQg54s85yph3vzRBx4Ck5Z9sj79+1l3535gGZK8G3XaWGeLy3vYQxvOxPtE1gr
         ab6VNF9bDFUudvFPMRvpvwJn+LFtSNxxfXylgExXcO/Mpj41xtteoPYKDcICfZcI/KOH
         rCowhHIG9EgP9kt5mt0QA0DAgIc8DacIFn/JGr/DiV79Ph9lBq3WYq8WH0B6vTdYReuQ
         8LJ7PFL/zOZQC50rwE8E5qd51RWJsU0ZgIRXMVPTk/DcWKSGSyluUjxZEE6MajihSgGX
         uzwxOEJcyek+MKvul8n8Wfjn9khUiUV2BzhXJJXIarxJrdF9bcKjbkkZzcDfPYlMDV81
         zd6w==
X-Forwarded-Encrypted: i=1; AL+hErGBEajWLhNvrZ6dU0aasRasU05TyK8tN/xPMa6dwx3aaH5hnTw26yKgtiTpwZklIcBlBE376ug8VyI=@vger.kernel.org
X-Gm-Message-State: AB4q+uESi9OE36Bz/tvdSZh3Q06tBMMQrXHSQRJ7SeFJTNLtCdVOy381
	0IGplChADPL+0syPAfHRp4WHofeyMhrfbiiTCGLS860cMoS+Bkgg0JJhTGUcmal5wf6JaKHtNcK
	GKosnXzTR3NvxMk+RFEdm/driBKlL1pnbueTy
X-Gm-Gg: AZFdTZeJVjT294+M7I9OgWREPIlco+ME2DVvbJLtYEuDfrw0cVdoId5ETR149qV3o/f
	rLdbLlAj1fJXtNsGvzHKQpAmKIoBnclE4+wT9IM5E+M8VMAGfH+IUNyPjvK6l+RiLgro9QsDQRc
	xlKTkpYk9uIvtV9tflB904sYqqYhxcMqBp1sXYxTbL4WcAQ2FIaNKDgbiKoQD0u6jRSzxV38jVZ
	Ekb8X/hXdRPDrkpdOWi4o8Jd0W6ugJP5Y7680KofGSbh24zzomutv7OJQ94EHJn4tnDMywXqNyQ
	/aOMb7dI/Y8iM7V5keRuJBL/nOVUPO1+TsMwkoCOG+ftmFfCFXO2CCj18Ol4nssfS7lwidbX2XB
	eNgRSmGMe5xnGFPxktPmY+7mnXHS9sAfabkO8rQo=
X-Received: by 2002:a17:90b:3f44:b0:3b8:70b2:456f with SMTP id 98e67ed59e1d1-3b931cfdefcmr65221a91.29.1797282131703;
        Mon, 14 Dec 2026 13:02:11 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8bc4a1611sm2538550a91.4.2026.12.14.13.02.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:02:11 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 2B7693416D0;
	Mon, 14 Dec 2026 13:01:39 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 13/23] NFSv4: allow a write delegation to be held
 across a REMOVE or RENAME
From: Tim Menninger <tmenninger@everpuredata.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
In-Reply-To: <20261211-nfs-write-congestion-v2-13-decc926ca54e@kernel.org>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
 <20261211-nfs-write-congestion-v2-13-decc926ca54e@kernel.org>
Date: Mon, 14 Dec 2026 21:01:31 +0000
Message-Id: <179728209131.3021263.271156450988856465.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797282098; l=2455;
 i=tmenninger@everpuredata.com; s=20261125; h=from:subject:message-id;
 bh=ATdOPdLf9+w0QrkPFZp4S3rVtp/DGZbFyBBDgWRdrfk=;
 b=FoGx1HVFKVuK3q4NM28Sr5Fs/nH6ysTXV3TFwbylUSQDOoCfcMIn3+LtEKDo91JZ5/cHeBSD9
 bC4Q+Rd9pZCCqATxE+TzpsHYhNWsYalAx3vbpVLqjYLnv+BrCYnrWKX
X-Developer-Key: i=tmenninger@everpuredata.com; a=ed25519;
 pk=nZPlfTnkwWNTqraxDCv+eNh7JBZRFxAoLY1xeLR6zXI=

> +/**
> + * nfs4_inode_return_held_delegation - end a hold and return the delegation
> + * @inode: inode passed to nfs4_inode_hold_delegation()
> + * @discard: the last link is gone; drop the file's cached writes
> + *
> + * Does nothing if the hold has already ended, as it does when a REMOVE or
> + * RENAME had to give the delegation back to make progress.
> + *
> + * If @discard is set, return the delegation without writing back and
> + * without waiting for WRITE or COMMIT requests in flight: what is in
> + * flight finishes on its own, under the open stateid once the delegation
> + * is gone. Then drop the file's cached writes, but only if the server took
> + * the DELEGRETURN with NFS4_OK. That tells the client that the server did
> + * not revoke the delegation before the last link was removed, so that no
> + * other client can have added a link in the meantime. A client can't
> + * otherwise tell in time: it learns of a revocation only later, from the
> + * SEQUENCE status flags. Nor drop them if a file has been opened on the
> + * inode since the caller checked, for example by filehandle.
> + *
> + * If @discard is not set, the file keeps its data, so let the state
> + * manager return the delegation, as it does any other. This doesn't wait,
> + * so it can be called from rpc callbacks.
> + */
> +void nfs4_inode_return_held_delegation(struct inode *inode, bool discard)
> +{
> +	struct nfs_server *server = NFS_SERVER(inode);
> +	struct nfs_delegation *delegation;
> +
> +	delegation = nfs4_get_held_delegation(inode);
> +	if (!delegation)
> +		return;
> +	if (!discard) {
> +		clear_bit(NFS_DELEGATION_RETURNING, &delegation->flags);
> +		goto out_return_later;
> +	}
> +	nfs_clear_verifier_delegated(inode);
> +	/*
> +	 * The hold must end in a DELEGRETURN, which a recall accepted during
> +	 * it may be waiting for: if this one fails, let the state manager
> +	 * retry.
> +	 */
> +	if (nfs_end_delegation_return(inode, delegation, true))
> +		goto out_return_later;
> +	if (test_bit(NFS_DELEGATION_RETURN_OK, &delegation->flags) &&
> +	    !nfs_inode_is_open(inode))
> +		nfs_discard_folios(inode);

Does the server accept an OPEN by filehandle once the last link is gone?
If so,
  1. end delegation
  2. check if inode is open
  3. >>> another OPEN can complete and a WRITE dirty a folio <<<
  4. discard folios

-- 
Tim Menninger <tmenninger@everpuredata.com>

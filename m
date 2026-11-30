Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796018119;
	b=Cxw/M54UTfxo4pGJAhJn084mnddg8B6N24atwoXumw2meK4VhKARlV+EAKeh8Hd5zzYw
	 4e5fP5T0gTxyP9rni+EuNcyFnNZqV6VzuQ0/7vz9NWnluCH48gwhMUCeviFGdpSOhRNJH
	 mr9FyirlGRR1Su4gqT2HwXH1oRw2JCyd5IDd4EifZ2oJMa3OBX9XglkbuIvf4+ql1oa4S
	 o+TqqAYwfNZPXvo3zgPDlFT0r/90ZqBZJjiYXxlkpdyXneQ1lqcP7todekbBH9kUJwH4I
	 84cfCMfQn4glbLoYgksd2A0j8xz0OBojJ8Nfx8oBX/lfkhZWFeFGhHNy5aSZyw5uZnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018119;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sTBoVbZMgLWt/3S2YSrDdJVUGAdbKnQN/dgWTAmgA3A=;
	b=rg57HXFU6ZTD9gqF49kIwWo4bv8ZFasKKi01eQR4hUwGOeWahiK6fSpWouj5T7zauKX/
	 L3I2/pprRlnT46zkKm6KyCmvT5x8Ft3vTv6w/WcwGY3wm/mHMtj8LHJlg+Wc18ok2emGP
	 Zy9Nku9BUkv2zeEPjZ5Jurlwq5WwtIAEhb0C0KfZtXTCgoHeUFpcJAAvAuc854Ok6cxWQ
	 xdFJ/uU4Dtu1VsIKtXRLTzYt+FcVrkG395uDfgjAaFOorhn7HgDbTN3qVGuDngmsaBTKh
	 IqHyhkzqO++IGZdUQO/L3O3CtAl9mgvAnT734wlGREJ/wion1uOclcd8zuZbEpPZVgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b="J7Ev/9uw";
	arc=none smtp.remote-ip=115.124.28.146
Received: from out28-146.mail.aliyun.com (out28-146.mail.aliyun.com [115.124.28.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA73606A329;
	Mon, 30 Nov 2026 05:55:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAA73606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=J7Ev/9uw
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796018106; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=sTBoVbZMgLWt/3S2YSrDdJVUGAdbKnQN/dgWTAmgA3A=;
	b=J7Ev/9uwF+t4e3me6qRz/1DOlfB2tUGSDpX1Jhz/jZJSKcZA1h+1at7NknMjc3GD599lwb93u9rV2DAKsvBCCe4iRp+HV9g0uHQ+ahi7/F6zp9UNK6o7EuNjmNPtwRt+Hs9spmD2tLK8WrGrEnaNowHmAPPkXNYLWhRIQklvnfQ=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.0746295|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0570072-0.00498009-0.938013;FP=15969278309726510218|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037006180;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=5;RT=5;SR=0;TI=SMTPD_---.kD3liiD_1796018105;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kD3liiD_1796018105 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 30 Nov 2026 13:55:05 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: trondmy@gmail.com
Cc: anna@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	liuwb@xiaopeng.com
Subject: Re: [PATCH] NFSv4: fix bitmap length check in decode_bitmap()
Date: Mon, 30 Nov 2026 13:55:05 +0800
Message-ID: <20261130055505.834766-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <413396f84dc887a43ccd3a752cd78ad58b7c1670.camel@gmail.com>
References: <413396f84dc887a43ccd3a752cd78ad58b7c1670.camel@gmail.com>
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

On Sun, 29 Nov 2026 17:04:46 -0500, Trond Myklebust wrote:
> The wrap is real, but bitmap4 is a variable length array, and a
> well-formed bitmap with four or more words, for instance one with
> trailing zero words, is legal.  The current code accepts such a bitmap
> in CB_GETATTR and CB_RECALL_ANY, and ignores the words past bitmap[2].
>
> > +	if (unlikely(attrlen > 3))
> > +		return htonl(NFS4ERR_BADXDR);
>
> Doesn't this make both of those callbacks fail with NFS4ERR_BADXDR for
> such a bitmap?

Yes.  attrlen > 3 rejects every bitmap with four or more words, legal or
not, so both CB_GETATTR and CB_RECALL_ANY would fail with NFS4ERR_BADXDR
where the current code accepts the bitmap and ignores the words past
bitmap[2].  The bound I picked was the size of the local array, not the
length bitmap4 allows, and I did not test a long bitmap before sending.

> Could the length be bounded without rejecting long bitmaps instead?
> xdr_stream_decode_uint32_array() checks the count against
> SIZE_MAX / sizeof(__be32) before it calls xdr_inline_decode(), and
> returns
> -EMSGSIZE for an array longer than the destination.  decode_bitmap4()
> in
> fs/nfs/nfs4xdr.c already treats that -EMSGSIZE as success.

It can.  I rebuilt the decode_bitmap() from Anna's v2 2/3 [1] in a
user-space replica and compared it with the current code and with this
patch:

  - attrlen = 0x40000000, message ending after the length word: the
    current code reads past the end of the buffer, this patch returns
    NFS4ERR_BADXDR, and 2/3 returns NFS4ERR_RESOURCE.  The length is
    computed as size_t, so there is no shift to wrap.

  - attrlen = 4 with four words present: the current code and 2/3
    decode the first three words and skip the rest, this patch returns
    NFS4ERR_BADXDR.

So 2/3 fixes the wrap and keeps the behaviour for long bitmaps, and
nothing is left in this patch that 2/3 does not cover.  I should have
checked the list before sending it.

I'm withdrawing this patch.  Thanks for the review, and sorry for the
noise.

[1] https://lore.kernel.org/linux-nfs/20261020163749.262930-3-anna@kernel.org/

-- 
2.43.0

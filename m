Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625082;
	b=TJd0B+/TLveRiNrCBOpxmO6yo+RrGB40xN8TCBxa0ybBVqkqFRYOK+2kbnTdmXmxEfoV
	 ltgEynpcGupj8IvEb85ZRBkOkXbKZP/ft+RfWfPPJhC/z7uDKGF3+cZ9TJG6mJVJF1yl3
	 EBmXRUWHf+7/qDoex0q7p5uwL57yNPtxVd+RJOtx/yr7WYaiCsSocdt1i1HrYixN2+/0s
	 xk/c1j44Wuv8deNWddaumh6EJttLG2uDnwSA6EzGX3TSHQT+emwkqIAvXX69UM6wkRBXB
	 q4EKTW1Yot40zhVytnE3tGvIBHvWyINgEfLAry5JcEl/LvYJgCkOeX3lmryi9iyzxSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625082;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=nUQuHQtiKLrWiLk98dZp7dWvcQkmK/zh9TKrKcwu7q4=;
	b=h7YxDH8NraRDshOQsylzAOivL/U1d/yOM1HWnEfoquibAUgbLSnRFTqAHTSSIFX8rkUe
	 cw6ixa6kheauEfM6FSgLAw9xgP9DNSFtgKrhZSUz4+4V/kS/wazIPmLOqb7RgO0bVhM5m
	 J9m/S+KhgrB+fAqZgHN53oBbKVpw2HxARDqij9E/ib6bOI1Z83UH7rucCffemszMWeeF0
	 cSszgKWcf1unLkorRn3AKPstwYJnfZufxtcD7AIrWf5m5ChLd6uo2yRwD3yY3oMfA23CO
	 ByTqXI62toqE26Beq35RZqAAfMt8fbFcLFEcdxGhyXZt8soT38kIbAFqQXLAaQoLLZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uz3gji9s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E16F8606A32D;
	Fri, 18 Dec 2026 20:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uz3gji9s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 811E01F000DA;
	Fri, 18 Dec 2026 20:18:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797625081;
	bh=nUQuHQtiKLrWiLk98dZp7dWvcQkmK/zh9TKrKcwu7q4=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=Uz3gji9sBZhiXlQxMzYJgt7tr35tW5BTUbn70N6Na3LjWG7Sjj/8ZsHaZRR/pImXk
	 adjvKa8mo8kbc7mVHV+Ggcbn4EgTRkjgr1pQwmxb5vRpo+paQpiJLk2mRvtNbY1+Hm
	 D2W+3WLSO7cghvMul858dEmq/iSBy/sz7XM4If+TuQDPz55JE1cY0d0nEoXBD4muVV
	 9hmUEWZP6mzrVmBTAuixSqGRAx7n9VvfMh1Fwj1htZYtt6AxwlcX69Mdu+ZSvVFZjt
	 CZvTK/vTexEj28Lv9POYi9eredTAHAawO4nKh+kQIQe1l4BwpudIH5S7Ibxs0XswQl
	 aJinlw6NzF3nQ==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id DEC51F40068;
	Fri, 18 Dec 2026 15:18:00 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Fri, 18 Dec 2026 15:18:00 -0500
X-ME-Sender: <xms:-JQla-IqXZVMduZHa0G-GBWWXgCB9NBBvEhVqS-yqHHsh4xWdkylaQ>
    <xme:-JQlaw8iGa1aV69Wkw6mLmQPzLgDNlfhodn-WxHxOdFR9bcr9M36xCYxO1mHnqIhF
    vcE9TDtAIQ-hkmih9WlQAsda5wErDwf4Zbao4DPCMj8CP9ZC-21nHMp>
X-ME-Proxy-Cause: dmFkZTEhHGr3g8ayycYy+jkvIhlLLMzWU1+HpuWyGqt0o1lBF1Q+wFgCbLjW6vmOHKaGHY
    twh/BaTe7HFKu5AgmvTvEPXmwrGS6DQisA6HdwKeLLY43hqwtBybE52jvDYa8qXRYdrXgP
    QXRJHBt58HwO3ogGbSRd4yU9lCL8BhNZj6hPk0hfymdkF/AoDXBedpPp7fC/Th4b84eK88
    AWYK41cFzW3ebQxklPL+4KfV4mwsvFru475XamHu7DrTuOOsEWlGJ9ccGHtZlkNQeDWsuI
    n5AVnrkWIm/5n87vUv+gsN3MHWmA3v3EESuA0NFRypcv5wqj7CkbROdyVMCgNwbnfH6yWn
    fUK1UpAP9ZU+i0j4TKqq4DmrMIGvxIlv/Uce1+qhX2f6GVPUhrOOSp2vG/S9R/f1vp0m7Z
    fvqQqNchFFAsDC8H3JSM4ZPWFoSQ+g9CHEfu4cyizqT8u2wnZoHSv3x1LSIk9R00NxzGBP
    n44ByzVzz0XTszLCirFveTx8ko38eF2e4MPG+VqMjCMXOOzy5RRmABN0BouttXToAnsq2b
    ENZqqQVz6oLhhASjXnlrrmZHeLSKxvYiB0bfWhdotymr0JGXMhuiSEwAGJsVxX3zYyOSLe
    CszhVYHj95/Rmx4HJEUllQ16N/DB8Y9RZKwuLDyC/vfVtXTtjWgG3ciuNQjA
X-ME-Proxy: <xmx:-JQlawq9FhnR2__DbD2vQVnI1ZY243p5g5K75nF_iBufBMwzH9DS2w>
    <xmx:-JQlazNgiYVk2l2pjWp2F2z46Sq9gpXuP_hRZdmDYy0BzBbUGolBWQ>
    <xmx:-JQla5oAlqSursmPnifwXlAdRGmW-6dt_dkHAQ0XryzPFdNE6yTZ4A>
    <xmx:-JQla-ue1SIkYdAP-sHSBGmuecI62arAdcNbQPIp0lWfeF-KMa6osg>
    <xmx:-JQlaw2kfWjMMyXrUrtK_FK2m-3xMBQMrZoqPhf5z9uoW2OcjGQiU5UK>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id C9621780075; Fri, 18 Dec 2026 15:18:00 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AdjlBgigShzw
Date: Fri, 18 Dec 2026 15:17:40 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Jeff Layton" <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>,
 "Shuah Khan" <shuah@kernel.org>, linux-nfs@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Message-Id: <06dbd797-23d0-40c1-9598-b78d35e31cf6@slotpi15m67>
In-Reply-To: <20261218-delegts-wt-v4-12-850eb03f1667@kernel.org>
References: <20261218-delegts-wt-v4-0-850eb03f1667@kernel.org>
 <20261218-delegts-wt-v4-12-850eb03f1667@kernel.org>
Subject: Re: [PATCH v4 12/13] nfsd: count a timestamp delegation the holder wrote
 through as modified
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 18, 2026, Jeff Layton wrote:
> +static void nfsd4_stamp_dst(struct nfsd_file *nf)
> +{
> +	nfsd4_deleg_file_modified(nf->nf_file);
> +	nfsd_update_cmtime_attr(nf->nf_file, 0);
> +}

If the holder returns its delegation and NFSD grants a new one after
nfsd4_deleg_file_modified() walks the leases but before
nfsd_update_cmtime_attr() takes inode_lock, the new delegation is
never marked modified. Its ncf_initial_cinfo predates the stamp, so
GETATTRs from other clients keep reporting the old change attribute.


>  	/* A failed CLONE may have remapped part of the range */
>  	if (nocmtime || nfsd4_file_nocmtime(dst))
> -		nfsd_update_cmtime_attr(dst->nf_file, 0);
> +		nfsd4_stamp_dst(dst);

FMODE_NOCMTIME is set only on fi_deleg_file, but if that file is
O_RDWR and the holder later opens the file write-only,
find_writeable_file() picks the O_WRONLY file for a CLONE or COPY sent
with an open stateid. The check here and the ones in nfsd4_copy() and
nfsd4_do_async_copy() then skip nfsd4_deleg_file_modified(), and other
clients keep seeing the change attribute from grant.

Consider keeping the FMODE_NOCMTIME check around
nfsd_update_cmtime_attr() only, and call nfsd4_deleg_file_modified()
after the stamp whenever the CLONE or COPY may have changed data. The
kernel-doc for nfsd4_deleg_file_modified() would need to change too,
since it tells callers to mark the delegation before stamping.


-- 
Chuck Lever

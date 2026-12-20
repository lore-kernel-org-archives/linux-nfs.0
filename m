Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761616;
	b=HC6et5M9OWqnSCVuTc082vkEjYXZQZ5x46Dp7Mx0ia+Z/LEXv/ul9Kw5FmifYXPbSZdO
	 rBsfJqJUrcET00Y48GStxHHCGY5oD4S6JpSFMuisfDULxXF4d0sD8T9KnEJO4gbshLBMa
	 fOvwaxk6DEI0BFZBUiYa/KbpKxOfpwA+Jw88rdATSb8Q2e/CCF4J/LSryxnIdF99vbbzu
	 r+A/cZT0Gq/gsa5fRS1e/mFKEHjc2zVUX74o4RgH78xH8fKfYUNvRyOIPjpYm8wQc/q/U
	 X1DvvlC/LruSveznNtWTj083+rGP8biFeRHxg53pus5g16/gAZEINMKMAowhhCb62OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761616;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=weZ9NZK8ACsVUc5AUSrGK2Wwy/tI20pEiIzGPufyCXM=;
	b=ez5QpH7KCUs6v++/ebrguEr6UxUZLrMW1LEa0XsyowiHvRiTCw0khMyT7ANEqUlgGFTi
	 BupabDltlQE5CCYdS3vEvFqfuLQm9fFDtFd5FLG/S9ck/L9B+RGZBEqkWhpt2Y0EEPTTw
	 bGrS9Y946BMGrd8V2LRIs45NYizgCAB2EBexPnw169QzMGQ/ugemVBjYFF/eg8BQs7TPW
	 9mIfkGOMGnQpivfv0KYkmYDd/JfPVXA4YlFtD9IVy1Fp+K7fDVJOtiHt1oMKe7oMilie7
	 dFTHIuCYPqqnAwC9l4mRKT8DoXHG6nvBtVeNfR17jEq97FqjmhPCPJw40vYWb3/Rchw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LCPdEbPB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6EE7606A31A;
	Sun, 20 Dec 2026 10:13:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LCPdEbPB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E0621F000D9;
	Sun, 20 Dec 2026 10:13:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797761615;
	bh=weZ9NZK8ACsVUc5AUSrGK2Wwy/tI20pEiIzGPufyCXM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LCPdEbPBIG7FFoOgC0MiNrJUCF01phCAlBm6chAjmuXeIYmbciC8fFr29VcqzvZAP
	 zl5Xf2YO9pvguXhDYnitmaGqnScmvwPJ++Y5snh6aHfBPh0q3U7i0VdWW2qOXjxJy7
	 hLbNnAmhqeE5dl53fS37bqrXC6l6K+8cyS2qJGFcyaVLnVIZCr+onVUGaYa9nvbo9D
	 7eIp/pF7CsKQZTL7NFS1XpFN4M5f8Jo1Tfwr2yaZKgesI/s3uXOZiy+aNq63qPMyE0
	 Lt7cEqrxlrkXuUUtHSAuXyrwkcH4iXqG++b8HhjTxUlF+yQxD+y5ZJVliMOfCh/gEK
	 geTnQYuipxylg==
Date: Sun, 20 Dec 2026 12:13:31 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Stefan Metzmacher <metze@samba.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	Bernard Metzler <bernard.metzler@linux.dev>,
	Yunseong Kim <yunseong.kim@est.tech>,
	Yunseong Kim <yunseong.kim@ericsson.com>,
	Jacob Moroni <jmoroni@google.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Sean Hefty <shefty@nvidia.com>, Ammar Ratnani <ammrat13@gmail.com>,
	Chuck Lever <cel@kernel.org>, Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Li Xiasong <lixiasong1@huawei.com>,
	Trond Myklebust <trondmy@kernel.org>,
	Trond Myklebust <trondmy@gmail.com>,
	Anna Schumaker <anna@kernel.org>, Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>,
	Yue Haibing <yuehaibing@huawei.com>,
	Zhang Changzhong <zhangchangzhong@huawei.com>,
	Wei Yongjun <weiyongjun1@huawei.com>,
	Tim Menninger <tmenninger@everpuredata.com>,
	linux-rdma@vger.kernel.org, linux-nfs@vger.kernel.org,
	linux-cifs@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/3] RDMA: revert the forced disconnect event, report
 a DREQ that can't be sent in ib_cm
Message-ID: <20261220101331.GD21659@unreal>
References: <cover.1797450146.git.metze@samba.org>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797450146.git.metze@samba.org>

On Wed, Dec 16, 2026 at 08:46:43PM +0100, Stefan Metzmacher wrote:
> Hi,
> 
> commit ba88a28b47a7 ("RDMA/core: Force disconnect if DREP and DREQ
> fail") in v7.4-rc1 forces RDMA_CM_EVENT_DISCONNECTED whenever
> rdma_disconnect() can send neither a DREQ nor a DREP. That also happens
> for an active IB/RoCE connect that is still waiting for the REP, i.e.
> for a connection that was never established, and after a connect that
> already failed with RDMA_CM_EVENT_REJECTED or RDMA_CM_EVENT_UNREACHABLE,
> which RPC/RDMA doesn't expect, see:
> https://lore.kernel.org/linux-nfs/f491838c-f364-41a3-b886-ec75d281bf03@gmail.com/
> 
>   - Patch 1 reverts it, as Chuck suggested:
>     https://lore.kernel.org/linux-nfs/426096d5-42e7-4b67-9e85-f4da470d0a4f@app.fastmail.com/
>     Leon, Jason: please take it for rdma-rc, so that v7.4 doesn't ship
>     the regression. It doesn't depend on anything else.

Unfortunately, I only got to this patch on Sunday afternoon, and it is
already too late to send it to Linus. I'll add a stable@ tag in the hope
that this will be enough.

Thanks

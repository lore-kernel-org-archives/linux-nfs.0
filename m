Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697379;
	b=PAoaJVABjVdHGHdEE7y30af42VASCXE0PysM93JbqzZTOW5ClOoZC0m84JjVRamIQA4T
	 6Xbd3DCC2Rr1aRX1xAFsl3k4MaSfCr1JdWLT4u2nTL0TqZSGBKB8RaUi97v5mz10NEaMn
	 SQRD6JluGeIlryMcY9P/4Ms301iPeB6evq/1xH4IMLWrQB7LlF8kNyCeNM6mW6GnO2Br3
	 2iV0OZ2tE6Qye83+wgiab/5jLMgparPDKrUfijZhSBzz2DxmRCNul+iA1Ya6gUvUroC0x
	 n/BMh7diornDktjZgGxfYalrwEDnPeJdEkLK7QOQf6idjLDfNORfqUAaJXDR52uK6rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697379;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6qr3B7Bm1kiNMCLqIoxBVvXzR8zj12su2trmekgT/ms=;
	b=mWgTWgMKcRHP7vj/IJXdtpEA8ZpFDRbQWjq8DJ3ThmxxUEDCcVFFqMTmXoGzIMV1IjJz
	 Pdmk4jGR3BB5VUpRVOEqBzfn0jMNZ9bLu/oYUNfP5NLyHwdqMiOSgXDeZ02kNcK44m+H5
	 IievxqI4s/9cTWuwpjltweWD4xEaBdwy6h+HCnNgSOY1txr2aFSbl2ga7na3dI6+pMWSD
	 GmclFUajMzU0/oIp4k5po3WSHbuIdn5DuVsOnS5xhvcwdYVRDsG0GbnSyi2iB999OyuGl
	 OVlt1O7KhB1EvjtxdeIcmRT2SPWnCHmq9x7cd18s1EsBItryWzWuv9iC46UZCYzpkRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Lc1G/Ejm";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64561606A32F;
	Sat, 19 Dec 2026 16:22:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lc1G/Ejm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A0861F000D9;
	Sat, 19 Dec 2026 16:22:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797697379;
	bh=6qr3B7Bm1kiNMCLqIoxBVvXzR8zj12su2trmekgT/ms=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Lc1G/EjmcKH1ER3BN6cHAxt4lcfhYlrvxNb9biF/mcqTJ01aAXPSuKQowcErhPAbt
	 9dCEvXjSxHVqauGmwewIlnjEWdYT/NcoCWKU266US/X+hoc/Oc20r7OgPns7QpfxF5
	 4ppS63GMERjYhEyOIe6f9J+Y2fJPRpMt5QRaO5R47KM1C8VE7Zs0hqeB7VKOXbSNXA
	 LC70IVisxSH1dO+f4l4v4otjhlt3+JxVqG5tp20uw7nTcgM8V449cjY0Ul3Xr2/A0G
	 u0F89BYWNld9/V4LqNSiTb4oU91UMCReKnz1sVoS2MtTC53PyDYj9mkaAkMFZbQ6qM
	 Me+jTfdegD+tw==
Date: Sat, 19 Dec 2026 08:22:57 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Chuck Lever <cel@kernel.org>
Cc: Donald Hunter <donald.hunter@gmail.com>, "David S. Miller"
 <davem@davemloft.net>, Paolo Abeni <pabeni@redhat.com>, Simon Horman
 <horms@kernel.org>, John Fastabend <john.fastabend@gmail.com>, Sabrina
 Dubroca <sd@queasysnail.net>, Keith Busch <kbusch@kernel.org>, Jens Axboe
 <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>, Sagi Grimberg
 <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>, Jeff Layton
 <jlayton@kernel.org>, NeilBrown <neil@brown.name>, Olga Kornievskaia
 <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey
 <tom@talpey.com>, Eric Dumazet <edumazet@kernel.org>,
 kernel-tls-handshake@lists.linux.dev, netdev@vger.kernel.org,
 linux-nvme@lists.infradead.org, linux-nfs@vger.kernel.org,
 linux-security-module@vger.kernel.org, Paul Moore <paul@paul-moore.com>,
 Hannes Reinecke <hare@kernel.org>
Subject: Re: [PATCH net-next v4 00/10] Deliver TLS session tags to
 upper-layer consumers (NFSD)
Message-ID: <20261219082257.1864d693@kernel.org>
In-Reply-To: <20261211-tls-session-tags-v4-0-849356f6c73c@kernel.org>
References: <20261211-tls-session-tags-v4-0-849356f6c73c@kernel.org>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 11 Dec 2026 09:48:01 -0500 Chuck Lever wrote:
> NFSD controls remote access to its exports today by IP address and
> hostname. Neither of these are cryptographically secure. For
> instance, a MitM can replace the response to a server's plaintext
> DNS query. As a result, a malicious NFS client can pretend to be a
> client whose hostname matches one that has access to exports it
> would otherwise be denied access to.

Hi! Sorry for the delay, I went on a long vacation shortly after
responding to v1. Came back this week and didn't get to this in
time. Now it's a bit late, Linus may be displeased to see extra 
lib/ code and uAPI that never hit linux-next.

I kicked off the AI review (was gated by YNL bug):
https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211-tls-session-tags-v4-5-849356f6c73c@kernel.org
We fixed the YNL problem so hopefully next time it will just run.

Let's revisit / repost after new year, please
-- 
pw-bot: defer

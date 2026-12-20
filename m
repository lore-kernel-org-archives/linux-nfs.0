Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797799282;
	b=imRKYujb7em7gzbMj3G1yerysOqfiMAbUZEHn9Etrzt8EEk6L1ycPnUWiQDqttuq1yvV
	 XCIv6pjrsw5hHffOXdFuO4xavGXiFiI+EGGxAHRQigiBQtzNY0U5v9/2abP69iEsfmthh
	 LD5nf4lrfQk6E7NiGaQiB6Ne7xEF4lK+VUbmsXkmmZFQLOjmU+K3WsyejfnC9hnltvBN5
	 zBeNkhmZZ4ZQIcYG+dMD0T/+N3CxV8jEq6jNbAOu13sVNlvBfpwmM1j3NSTLj1jr7+Ykv
	 Hdg0cZHl39tm39czv3nRzcx/UGg4blOsJAT1UkrVQNhZHj/27z7EU+DhDeKRGK0zlww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797799282;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=e2Qb0KWXbxESBrGNVjwOPcdFrUQc9EEvEDkEQUaKOU4=;
	b=MX902B2sYPPDevg+Kcacv1mqrtWAriH7pOxosT5JbQVvXJLUECFWuv08OOGfPZYO9UNk
	 H0Ji7/qUWndnl36wjroTIYurZflkZDPZ/yH3ohe3B953fnT3R7yrAdDAkUXtGLWBd8t63
	 yrpEufTjcs/uNRaxfXKxfTylInz1KL17CZZE1Tbq0UqKG5oqF+TpuIVQC1sqOs8OrE7lc
	 kooYWOPjFnrv2iPhXU+bBW1p6L7Srx3G08sOtejpECLS/QAymMY9FIoPKESMYeXIHbkMd
	 5FnCU1Sh+1Jk5e3VS7d9UJnO1cF4wWnC1VSEOqLiuJ0K0IaGT8gJ0LzOn63DbVr4y6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hvfxtuQW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2C7B0606A31A;
	Sun, 20 Dec 2026 20:41:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hvfxtuQW
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 0FC041F000D9;
	Sun, 20 Dec 2026 20:41:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797799281;
	bh=e2Qb0KWXbxESBrGNVjwOPcdFrUQc9EEvEDkEQUaKOU4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hvfxtuQWPSfprcFFfg8DGDoaGWNLxyorETdbZDbP7h3WyisimsiYCgt8BX85FYnc4
	 MASybAXdLVXg5UqIj7/LTuoVcNuKPblRCRWbtuZ+F6tnIqHCYr3AHOOKOaZp58aZCQ
	 YZ8t2PCPp51U/kvaJvTWais8WwiYd2RPv9v0dN0bOLTm8ik4KeGDUPeZ9Phipkwnfj
	 OI04FiTsFglXWDfK7/bN+L5TMkL62wSkIptQ09RKHPG1ii5USS1uKyWH+mxLfnagw2
	 xQZrI30kZD5hxPdrIsmEYlPxqlub6fkIxNbyLO7mfXIcn1PrKTvXA4WWgw82ak7IwX
	 wJ7KdHvVNJk6g==
Date: Sun, 20 Dec 2026 22:41:17 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: linux-afs@lists.infradead.org, linux-cifs@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-nfs@vger.kernel.org,
	linux-s390@vger.kernel.org, linux-security-module@vger.kernel.org,
	netdev@vger.kernel.org, Alexander Gordeev <agordeev@linux.ibm.com>,
	Anna Schumaker <anna@kernel.org>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Christoph Hellwig <hch@lst.de>, David Howells <dhowells@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Jakub Kicinski <kuba@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>, Jens Axboe <axboe@kernel.dk>,
	Jonathan Corbet <corbet@lwn.net>, Keith Busch <kbusch@kernel.org>,
	Marc Dionne <marc.dionne@auristor.com>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>, Paul Moore <paul@paul-moore.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Sagi Grimberg <sagi@grimberg.me>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Simon Horman <horms@kernel.org>, Sumit Garg <sumit.garg@kernel.org>,
	Sven Schnelle <svens@linux.ibm.com>, Tom Talpey <tom@talpey.com>,
	Trond Myklebust <trondmy@kernel.org>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Willem de Bruijn <willemb@google.com>
Subject: Re: [PATCH v9 00/15] KEYS: Drop key_type_dead
Message-ID: <ayg9bRWcHG1dAp7_@kernel.org>
References: <20261220200308.2963925-1-jarkko@kernel.org>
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
In-Reply-To: <20261220200308.2963925-1-jarkko@kernel.org>

On Sun, Dec 20, 2026 at 10:02:53PM +0200, Jarkko Sakkinen wrote:
> When a module unregisters a key type, the garbage collector makes several
> passes over the serial tree to find live keys of that type, change their
> type to key_type_dead and destroy their payloads.
> 
> Let keys and keyring restrictions pin the module that provides their key
> type. This removes the need for key_type_dead. While a key or restriction
> pins the module, rmmod fails.
> 
> Release cached keys before module unload. Where keys can outlive their
> users, move the key type into a separate module so that the keys do not
> pin the client module.

I'll do v10 to fix the remaining Sashiko issues for this but after that
at least two week break.

Br, Jarkko

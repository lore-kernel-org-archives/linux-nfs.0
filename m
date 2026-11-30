Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033667;
	b=r0BZclZim4l/jQGd3aTdve5RnxkOh++s1JUtNTLr+6E13wWifsikygxbV913BXzst8tY
	 oE62qVHA9OVOiPHbhtG7GWjqA4jBk2onyMdgh2lqERXzRMGJJQ10NMnQf3x9Ra4Rn2uwA
	 kdLiyQVILHCE+Dl32tJU1om5wO+aiDE0rHvh6aD79yZetF/s36X9VHPZvOmSE9oy05AIC
	 X8OKZIL23KntxCEY2PpHyFCQpVfXktRiXo7VTE6gvu8LwZnNUtMg877CagP0RvPK0T/ze
	 ejfB/zkleBiFq1nVj28UYk27maCP/YgPffdH1PxuDtx5jZcbOZe70TvjmaqG6GFWHng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033667;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=uhM1UTWuc4g7yfe725dymwVdxVySHHcDwAeuexSN2yc=;
	b=g0UMhgUi9ZBLsJ12XiiOetPZ7vqMZGCHlR11NogKckSbUhLxUz8Xmeoq0LVS6+6Ppm9T
	 L4Lc6DHslaOwBAEmYKySVRX+r0eNYwQqcNhx7GvZD1dKfYOaTGdRtYnVX6e+3pnRW5o3C
	 Nq0ZGdGz+Uzda4VR9rNawp24r3PRvxfk+bIKqQBu1dYzc4GcJ9EugfxfH0Px4Wp+6+CYf
	 5FiDTPOF8qFslbpeHW3UvdOU7k64wEOAjJZ6FD7vy7qKrajLrQbnMygDQMxfxmD80bo7x
	 TlA3o0wEMpb/5Vdn4tFiQaXSAaDj+11N6P1tyd1STwwKxiQRpo0rKqP0orqXgejlUag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jLGO2vQZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1154606A327;
	Mon, 30 Nov 2026 10:14:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jLGO2vQZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 191B61F00896;
	Mon, 30 Nov 2026 10:14:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796033667;
	bh=uhM1UTWuc4g7yfe725dymwVdxVySHHcDwAeuexSN2yc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jLGO2vQZEcU6q1K9v0ULLSg6eRkfMkzaDDph+//Yiz8qdPrBA08Ryyp/MF5F0z+T0
	 2Dk80OQk3RFFSBhmGkt6T8eCXjw6bLu7J3ffDeJric7rq7/Y211g0OcH7GmhHVVZTc
	 dXRJJ+ieHdTOvrUhyuEbDAbdYitJmNe2r10imyj6wPokdEXHwExL1DyNo0Pq7TIMH4
	 I8URcZaySlkBAiFgwEFk3Tw4+5+thUu7ACPFkBfZVtvGXtFasHXsSivLlPLcbdXgwa
	 6iXSgXqsn9n9Ylb318JpVpaPygrQsBviF8v55r1KaoUQuJJcgdnLF2kkTNs2plLWmA
	 MlNa+oAvzjW+w==
Date: Mon, 30 Nov 2026 11:14:16 +0100
From: Marek =?utf-8?B?QmVow7pu?= <kabel@kernel.org>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: keyrings@vger.kernel.org, linux-afs@lists.infradead.org, 
	linux-cifs@vger.kernel.org, linux-doc@vger.kernel.org, linux-integrity@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-nfs@vger.kernel.org, linux-s390@vger.kernel.org, 
	linux-security-module@vger.kernel.org, netdev@vger.kernel.org, samba-technical@lists.samba.org, 
	Alexander Gordeev <agordeev@linux.ibm.com>, Anna Schumaker <anna@kernel.org>, 
	Bharath SM <bharathsm@microsoft.com>, Christian Borntraeger <borntraeger@linux.ibm.com>, 
	David Howells <dhowells@redhat.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Heiko Carstens <hca@linux.ibm.com>, 
	Jakub Kicinski <kuba@kernel.org>, James Bottomley <James.Bottomley@HansenPartnership.com>, 
	James Morris <jmorris@namei.org>, Jonathan Corbet <corbet@lwn.net>, 
	Marc Dionne <marc.dionne@auristor.com>, Marek =?utf-8?B?QmVow7pu?= <kabel@kernel.org>, 
	Mimi Zohar <zohar@linux.ibm.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Paul Moore <paul@paul-moore.com>, 
	Paulo Alcantara <pc@manguebit.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Ronnie Sahlberg <ronniesahlberg@gmail.com>, "Serge E. Hallyn" <serge@hallyn.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Shyam Prasad N <sprasad@microsoft.com>, 
	Simon Horman <horms@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, 
	Sven Schnelle <svens@linux.ibm.com>, Tom Talpey <tom@talpey.com>, 
	Trond Myklebust <trondmy@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>, 
	Willem de Bruijn <willemb@google.com>
Subject: Re: [PATCH v7 11/14] platform/cznic: turris-signing-key: Flush key
 GC on key release
Message-ID: <aw1Ma5ClhwzpuGep@solitude>
References: <20261129170543.2915157-1-jarkko@kernel.org>
 <20261129170543.2915157-12-jarkko@kernel.org>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261129170543.2915157-12-jarkko@kernel.org>

Acked-by: Marek Behún <kabel@kernel.org>

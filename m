Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854761;
	b=HXzqoXmt3e0g/DeY9I4cnglN0V/sz4UOSpGetFYqJOG+SJfbz4Jm2/k4GM1EP8K87E0N
	 D7nRwgxk9FexBVDLuDswBGQeYnU/cUVqMLi3EMnjDAMsdA7QBIVRcuStcboTa/Lel/o5Y
	 s/PfHhSVcUGXWkHsET2+ZvDzQhYYLl5Cz5p1V1BjH4lVTN6KWgFppLKWHYONSxKQpOjk7
	 Pb6QWfQLPYz8E+xxD5h5Mp84n8Jf0MHYRMXJyQEFGB0ZOEhApFNbMX13jlZwlZLD3B0h6
	 EJhKw2gO3qIokPjU+VRnnKXK3QYQoaPDiSIww/n6zZ7kBJpvCbfoufFzNRRXnBQe9dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854761;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=v7STrrjejo+ayzuNYHyxXcUxXTIfa3f2dT/Y9KsNCIA=;
	b=Dr8ir8cGRLRMWGzH2LlN6bVUUhcV+VlSL9ZKqH3zNIN/tK65zTbXRxNhnQgkYaDIsK+N
	 wU58j1QM3IHUXBmQPTbczO7zU8KF2mxsuFUL+WKPARQDZ2LQ6k3No8F8jPWgGijnn0h11
	 5zLzyiEHjqWH7Toe5K57thW/99fnM7+hTxjD8Xf0muidBxwp3dGRHeNBVGygjccLy8pTD
	 SRfKBGTI0UZqEPtqoMJLf6LVj8/ly+msQ03bSaz6QUA0Zs2OqykRlcdVfdZJxaPTqnXeB
	 wO9dkMMCWTjYTtrripqmO5s9yxs2XeUbJ6xWSWvPgxDhmeXEnSR98wkJ45QVmoEuHSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a8pJblM6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28858606A31A
	for <linux-nfs@vger.kernel.org>; Wed,  9 Dec 2026 22:19:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a8pJblM6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F8BF1F00936;
	Wed,  9 Dec 2026 22:19:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796854760;
	bh=v7STrrjejo+ayzuNYHyxXcUxXTIfa3f2dT/Y9KsNCIA=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=a8pJblM6nis6f8ihOoVheBA+TP3gRuDBzLAn6hhAFkgwyA5MfESXel7KXARqR5yYe
	 PxFt73AEi727vnE98X4Or5D4j2mPtED+H1TQCX5vBCytfsolVaATGtSOCBU9Q4nSe1
	 StftUzaaDO5g+7RhNP4C0gu5e12o2lcLO5zxKU9HmCUpinsEjEommk8tkJ0d5EJi/G
	 uE3ygZfLDPWMuFkrnafq7EGYVBvQ4wZpHAengMveLaTbCL2f3BqI3C/FS7DHi8FZ3J
	 6yE3bOciRYHcum0eHxNPbYR7yfNQQXXpujPkvAcLH/gxNwxYs1I7DLjzpMBF32qBc2
	 XcpR6653l99+g==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id C20FAF40066;
	Wed,  9 Dec 2026 17:19:19 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Wed, 09 Dec 2026 17:19:19 -0500
X-ME-Sender: <xms:59MZa78UEOiKuo-QMoPbXRvOfdEjiVGW03Pt26E_S4Rc5zIINGDWmA>
    <xme:59MZayhDH983_0tpNG5Xw3XW-4zPEjvlayPasslOu-FItOuBtVToQJpaVGIQoRuTq
    SPDlMgMsP9qvyIcqc4wsVy9bwqxykvqjd0Y-XeWpaPV4OVTjJmBB1DA>
X-ME-Proxy-Cause: dmFkZTGngZKrb22XsPQF8QvjW5Id6cI6SQniBAximC/Pp4c4fW+lReRQDSt8VtUCTBrbyK
    uBKu75uYtkUQRE25Ig5vd6whCy5bHglCbxXwD4P71GmSsMaEFKHhI9YjIZUQ6jOP/2pBZQ
    W1ZB8Gc6ESWQBVHyNaVm3YLhl/2Dl+KXPn15b2UUkm9vWoHAqNeARwZwFmGBBaWPJJ0+Ny
    m4geHCrle26egoMjNg5FzSd7zm7K2pIuXn8uYKpQJEvrMFbcmDHHouHRRyu+EioVn3uNPY
    10E4pfUwp0cQsNBUoHeeP/z8U46+4Mhgka7e1aTw39KhKIB6jEKQ+Fs0uSxAB6WmLn8qM/
    EkhylKnrdC0ypzczxpW+iVrofH1Nf/T0A5krnVQU2Y+rX56jf8EG6fAEt8yGgzOdLBw6ou
    tnbiyoGahDSdZpS+bDvOFXwzmI1HWitWTM6dnkC8X1xxivtw6fm6lWiwJlNYEhooVOiVS9
    /NMS6TAG9Tp1Sg2VhtCSKoH2UDOxHu1N0FmoBQumY3V8Q699aYNnid4JSYrIXz8Hc8vDvO
    ybXW/EeAgVJ5dVu5o7geArdA+cKlbERYOPAEZ2jrXhuasPvyjxJNCXRTHsG9U+i2+ntUmt
    bcOmK7lWCZcJeE/wp5ILrkgEEtrf5lwjiowrO5xAqr8OW49MWaTNFxpyk79g
X-ME-Proxy: <xmx:59MZa_k_op-nlcpCv3Dt8CXwYuHzEUHPvr3gFs3bzYN_yVqOOfNv_A>
    <xmx:59MZawoBO34iP9CBqPCtR4INoKMDPKZfmXylGk0k8173j1PKOKP_Ww>
    <xmx:59MZawGjhxAvr832BClXqwU1svE8x7gZjawLURz7wyWrYpldAhJ1pw>
    <xmx:59MZa0ybtVfe529D-uFtEtjt_s0HbBWnKm7HNCpGdwq-IpSuuwJNUw>
    <xmx:59MZa9p61Bue_2EQRFJJ2f_qiNgoZPIejj7c1szHGtcy_wVJLLtRJaZZ>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id A6CFE780075; Wed,  9 Dec 2026 17:19:19 -0500 (EST)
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
X-ThreadId: AD6dK41N-r9c
Date: Wed, 09 Dec 2026 17:18:59 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Benjamin Coddington" <ben.coddington@hammerspace.com>
Cc: "Trond Myklebust" <trondmy@kernel.org>,
 "Anna Schumaker" <anna@kernel.org>, linux-nfs@vger.kernel.org
Message-Id: <db668c4d-f700-4af3-a948-288bb34f85d0@app.fastmail.com>
In-Reply-To: <B03E4CFE-9162-4AA1-AE10-98ABA5098278@hammerspace.com>
References: <20261208-gss-seq-span-v1-0-9bf00a000368@kernel.org>
 <B03E4CFE-9162-4AA1-AE10-98ABA5098278@hammerspace.com>
Subject: Re: [PATCH RFC 0/2] SUNRPC: Hold GSS Calls until the sequence window has room
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Wed, Dec 9, 2026, at 5:14 PM, Benjamin Coddington wrote:

> Pretty nice - I sent these two patches through the wash with agents, and
> thought about some alternatives, but I think its a good idea to do this.
>
> I can't see any major problems with this approach, though there might be
> other things we can do to help.

Yes. I'm still looking for more.


> For both:
> Reviewed-by: Benjamin Coddington <bcodding@hammerspace.com>

Thanks for the careful scrutiny!


-- 
Chuck Lever

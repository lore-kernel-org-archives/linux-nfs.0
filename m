Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460403;
	b=1Jo8v6+hQTxPul3SmkVzknYCTPY0/cygHFvrGc2UoWeotV2u2XaQQnEx91/fqmT8p2nd
	 xNvRmYilj3/9L6hJzgFNOEfQMcWG2SEFMD2/APy/38Uu0MZwbAFSDAMQQTaZTNjIxC64v
	 0r/9HcM7/cmNmbGQCD9O4644R6k/y/h5/zHhc8UxSf8wOkwIdnWujKUYhPEOg6hfsWkdU
	 clk7tzSbU4mX8wVpbHGPcLNem5qEb2lqi9fehZF+XwGysVS03F3ery+3awc8VL368EcwY
	 inszRztWe0/rpdIfl3oMoosLRYzgJq0LXdD/01/4YP7C1DF1QveNAJ6gCvHJUlUeJwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460403;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=PoHTUs+fZsfl0+xZLCH5HsHaSiDJslyMKuFFbA2lH6Q=;
	b=JzCR5X5ETgDfbragcF3z6Hcq2IOPzJl2F3dKbFIOdzUBRLoF96UUQ0iun2YsyQ+7QRsA
	 XcyWTQ15AkGOO2iIsSFpTWocQyzWbctyPxNGAoghrnb17pFpKBqRkCrbw8J1ILs7o9PuK
	 AOO76zP0i8WfVQ5Ot7BdDTp3ASf7Gs7VBobNY3Dwuu6BTTyaaqAfBjshLaMgt3bdBgtzD
	 VP7nQtqna9T+7JdrpKkSjjlRe9VTABgGIe64t9uTOPcEb6KffWMnGnKrTwDAnroxaWeh7
	 4kI9m8KlQ/TzIEKOgZkKr7PioBYcqFHfvNybA8i4oIDfvF1p69Y/SSfZUGHjUerGmOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=daBT8Ts7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6AE5606A329;
	Wed, 16 Dec 2026 22:33:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=daBT8Ts7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13DEF1F00936;
	Wed, 16 Dec 2026 22:33:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797460403;
	bh=PoHTUs+fZsfl0+xZLCH5HsHaSiDJslyMKuFFbA2lH6Q=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=daBT8Ts7FFMyg8yYuVWm386cbeg5lzrADJ/I1N3AEDpX2gQJMxpDBJwWFwN8KNsJf
	 Gqo1lojAbZc/3TeJmjKUVO+eZXYY/caBJxZZD7xZR2ic/RrB9Fe0ZGuHHNl6BTpTXy
	 N916LPXXWFalQuzH0v97F8SemPMrMyfTjsI9T+X+f2Q90B1b2yZgYpD8PzpZ/XPY8x
	 /FfN8fQmC2gwxn8mS4YpkPPxO+jER9CmH+PQhp/vIL3r/Q+Jis8dqhOFKPl6SjHkn4
	 Cfi0wyPQTALWBM9EoG4nd8D7mjPbEbYEGCEC0UTiPWf0X8fIKavu473m5T17RXOJnU
	 XJCUOgGSfmzVQ==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 543F7F40066;
	Wed, 16 Dec 2026 17:33:22 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Wed, 16 Dec 2026 17:33:22 -0500
X-ME-Sender: <xms:shEja5Si9D-l93GLx0dpN6xyKQHyHtkdsQWvrN7mpFSKT4WncVI-hQ>
    <xme:shEja9kEORnJ5dUBbToZ4Zapk0_yHOfkLAcj_5thEQ5b_o3Ox_leh_l3dgC8Dw48X
    hIO7v4vpoxVuOMegCVbD-aNeDy5UH-QLv9CG5NU6N5FqN7mrseo556->
X-ME-Proxy-Cause: dmFkZTF26niDwNl49goeiaruVSCCn0Nq2kPhWR6DIc9+SnGHL7fCaY5gmZjRN2UVTtDNnl
    gO5wyDI4W6AtiYnk+Q8wnzTVDJp6C77S+gaN68DKqlxgPcPoBPeLoWp3qdk2U9CRwQBMsl
    oNSIBT7eDqwrbiYKkzdnUGaEefJG0PjrdGQiTebIg41YPD+QD6qL+sHm04lB0h58+lF97n
    ByohQ9TG+PEaMaG1/i+YBEd/IfDSIez/0SJXePANGFRyUjwZzuThgsmD2L38H3HgTyI0PA
    8VYV0PtTSDDxPWuRf3UFrU0LABWq72YyCPHnDp20xwkEqJa6xP1g4vmS8Zu2qDS4O6VbAi
    zG/xlZz0//CYfhqYTuJeQAYhe/hF+CaxuLXPrXzKJDVkFFgJp8n4rn0hm+FsNHH2EVxGF5
    bPItF3VqU5UFTgkGTQpFV52wTvmrBDGPl3drs0JMijdiNb1OEnlErN0ZpDPO3bDkaETr77
    jQHcCsSjcYlqBWXsYNaoUSA+3eW1H6iz4CUi8Rk+50vRWK+5Xlo4J/RfMwAH5gZpqYz8vO
    HjzbN0yOXYTXnYvNYy2oGeTqG7sHvvTfjvtUcT6RH253XvEtxJM7/iopMHO2a+rmltHcjN
    NAljEiif9ZRrYJiwLMo+T0dVZTUJndPchQyrwKr/roOxDPNACUAzZ4HiiveA
X-ME-Proxy: <xmx:shEja-yeEyn78O0aqxrrkWi42S6VOOld5XkUMdpf-_0jGOsDd3IX6g>
    <xmx:shEja22Zfr_gfUeLtXJ2gk-KHcT4xMWFfB9AIeiqVcTQWOrJ_2ZgQw>
    <xmx:shEja0x64bA3yO_O1eSP73o2k0Zazzf5o1xKEylAEWoZquEkmjmCfQ>
    <xmx:shEja7VbZrouTuZ5jc-eneBlhvg3qRJRHiRBla2mFmsnpc_xTpSa7g>
    <xmx:shEjaw-C8zDxiJeSvp8_7aB5zVA55gFmX5dbfrEB7fKG-b6g67sx57iQ>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 31C2C780076; Wed, 16 Dec 2026 17:33:22 -0500 (EST)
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
X-ThreadId: A1_s8LwK9MJV
Date: Wed, 16 Dec 2026 17:33:02 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Jeff Layton" <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>,
 "Shuah Khan" <shuah@kernel.org>, linux-nfs@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Message-Id: <4daea49e-d6e6-4b47-8b55-95b65e546b1c@slotpi15m67>
In-Reply-To: <20261216-delegts-wt-v1-3-8651807cda2b@kernel.org>
References: <20261216-delegts-wt-v1-0-8651807cda2b@kernel.org>
 <20261216-delegts-wt-v1-3-8651807cda2b@kernel.org>
Subject: Re: [PATCH 3/7] nfsd: do I/O under a delegation stateid through the
 delegation's file
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

> @@ -8618,6 +8644,8 @@ nfs4_find_file(struct nfs4_stid *s, int flags)
>
>  	switch (s->sc_type) {
>  	case SC_TYPE_DELEG:
> +		ret = find_deleg_file(s->sc_file, flags);
> +		break;

Sashiko reports that find_deleg_file() returns the open directory when
the stateid is for a directory delegation, which bypasses the S_IFREG
check in nfsd_file_acquire(). READ then fails with NFS4ERR_INVAL instead
of NFS4ERR_ISDIR and SEEK can succeed, so nfs4_check_file() or
find_deleg_file() needs an S_ISREG check. That seems like a blocking
regression to me.

When the client holds only the delegation stateid, DEALLOCATE now uses
the FMODE_NOCMTIME file, but nfsd4_fallocate() does not set dl_written,
so DELEGRETURN does not update mtime and ctime either. Could the
ALLOCATE and DEALLOCATE marking in patch 6 get folded into this patch
or maybe be moved ahead of it?

-- 
Chuck Lever

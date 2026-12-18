Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625019;
	b=iIcMZ8f3hfILL2q5ueKdBtiOIMAjLryYy9B5eqUdsxCyOucA6/k270htMPwX6i+8U6Jb
	 A4ZKlgTPIKaYLb6jsLWqlx01mnQJzajgWAyMNrZXoNj0N/yS1IJLBJuBoJxAYO7QWsIcr
	 /E3dbItethmCHB832UMOZ4j6HmMmPW4dJkpL4wQfmPcMkcKxsv/vGE/H7hqXej1QmQfQE
	 KmCUtHHauX3H6a5K3nF6fXqX5aj+KHc5PGRFpJ1q1934wYYi+OnBaSgL87rK/pmM/djFV
	 RhMtaJPcMLCvwu3GZW26Dx/FjrCar0WFazpX0/K7rcDKCUDj5jbcwBwCdUc9AIdjnjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625019;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=5LCSBtcbF2DQ3+x3w0nfjZLgAvISLyHhou9orqJdQDg=;
	b=dPuj1tRAiXDUlc1Ip3p8osI0kOQgKch7qD5VrCgVL58YoAci0oohTIK4NfkgtxdnVmX8
	 mOgYIqZ/Q4U6znUOOQLl65gMfIhL0fq2Ydon+Zw0UJ5x/MzrNGnUIIY4dDmUzAGeOvaET
	 iX9XeTO4KeWfXXjXaofLFGDUPvK3V0ua0VsmQuBUdZL4GU62SuzRoLfIqrChxM81VTQVh
	 urLTyY2YM2bjpsyxRZY6BZqwu6iXCgrzraKcCJRG7riq1ICjPJ7lkUk4ofkHXuTtGeEwF
	 qhf+sMzbvj/SSpWJMZzy9C4mB4Cyo/wW4cEX0y1jy8cz6iwGlxGEnewrZMvspQ1o6aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZp4g4I3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC97D606A32D;
	Fri, 18 Dec 2026 20:16:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZp4g4I3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F2A21F000DA;
	Fri, 18 Dec 2026 20:16:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797625019;
	bh=5LCSBtcbF2DQ3+x3w0nfjZLgAvISLyHhou9orqJdQDg=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=FZp4g4I3a0G9uNkUaDvm2qS3Fq4ST6ILZduwVvAzTtZhhNRPZHboT67Nl4gcaBo54
	 JAmtxtzLmk+sH/H3bf88BcWQA88I/83MJsnyBJXm/9rwWQqCj6b5s+UlcG5GLkN6kc
	 UNK8m+2fOXlNTJ9lfF2apf3OTKoUUGkHGN6ZDeXuKX0AnWDpTwXMVIgsRhdssJzpWW
	 C98rjhZQKfkuQmVVy0fKm5cLqxu4q0Ff7vIOIivfYa0MCuKOsz988VScCwcTlSczXW
	 z20vAMs+7A7UTOw5bGEh33fJH/96oO8/h91MS3KdlRHqvcRB4vQO4JhlcXW/qvMDIh
	 fHs8EqxxVvWQw==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 720BBF40068;
	Fri, 18 Dec 2026 15:16:58 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Fri, 18 Dec 2026 15:16:58 -0500
X-ME-Sender: <xms:upQla9EszkFynSEnTCJ3xDnCV8u7enPj71ZMWk3TrZ1njQkDK8s6Uw>
    <xme:upQla9KuR6vIT7VQbuiGccz43arHYG2PrxpAx-JlWJTeGPz9b44mm0L0KZ_Uem681
    ZWamZuvPfeXGNr304R3DD2J8pfPVLmrrOhkndEj066W6vniX6jpEK4X>
X-ME-Proxy-Cause: dmFkZTFmVFxy/8a761JbdBzGl87eUKqLr8NS7pNgURVO0BkCik7VaSMlk9P2EOfxC+Ettl
    ac93NqTjjVywO5gBT8hoKL3TsNxa0IMaDoA8WBJlwgZ4eS+RVh3QzyYEb24/dt65Yws2lS
    bpTSgZW7S3maeuuTTTqVvXjf+mbAv7F4GWeclPDLTbQiBwXir0kBWMwyQ1tNPMLGnC9Wrj
    dE77T5+Cem6RLXBPfQIufE5v4oWQeRDW85IpNtxFsVyPrw86vdM0QVOrsAn5Dmgbs/vw70
    6ALaOBLjmUyGgow5rC/xirgAb0cI0HgD6PPRN944rAvCEWDk1qu8mmflZ5G8B1K+qzh8Up
    yeqtBwJ32/kUPkp/5exR2mTld8zFfsXeUMcreLNSPigauxau3ZCnnIQNbQC6pjgKTQfb6A
    LUrj1xZPsHm4uK/K/R6qArfZA2OK71kJbOYPN+nYMOboG1mGo7tAs48NyfF3L9XAHz7/rN
    rNTPZqiR5xD+j6kUo0S+gHTUXN8ewaCQbR2eozrUJShs7gll7/KT3RJWvY21PjW4bRWYou
    +vkF2dlMxMPReQmKhd9DBSAdSPYHRf+nezCyigAWrA9cebs+kcFchD0Cas6/xhE47JpWxp
    /yNXu2wSpSCAFSWks43GyEDP6LXwg+0H6yLwVOvdJWFX8Exb48R+9Tf3dEUQ
X-ME-Proxy: <xmx:upQla6HakLuOJA7PmSJZj6vIiHJ5SYBlEpKRiQ7WXj4siVLsRus5kw>
    <xmx:upQla36jUaMgDmhW0CRWOfzaNggOcBtiZTfR6RXP5CmUAmOWVRU-KA>
    <xmx:upQla4kJdFJJSpBR1dPoBnd9ItcAhOVHpEpE6bURLqfYUug8XXN77g>
    <xmx:upQla64muiS6zvYbRksURwaLdNVM_aVJiX7A2-2UtSpOjvYWhA2ASw>
    <xmx:upQlaxSkiMpjd91jqGoR7w-rW0k4uCGtQgRpPWgr1EuW7TTxHYdzT0n4>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 5E411780070; Fri, 18 Dec 2026 15:16:58 -0500 (EST)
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
X-ThreadId: AzB6bhTYx0Ls
Date: Fri, 18 Dec 2026 15:16:38 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Jeff Layton" <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>,
 "Shuah Khan" <shuah@kernel.org>, linux-nfs@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Message-Id: <80eecc2a-b9d8-4daa-a576-ff86b603ed94@slotpi15m67>
In-Reply-To: <20261218-delegts-wt-v4-8-850eb03f1667@kernel.org>
References: <20261218-delegts-wt-v4-0-850eb03f1667@kernel.org>
 <20261218-delegts-wt-v4-8-850eb03f1667@kernel.org>
Subject: Re: [PATCH v4 08/13] nfsd: order the dl_written test after clearing
 FMODE_NOCMTIME
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

> -	if (!status && (READ_ONCE(dst->nf_file->f_mode) & FMODE_NOCMTIME) != 0)
> +	/* A failed CLONE may have remapped part of the range */
> +	if (nocmtime || nfsd4_file_nocmtime(dst))
>  		nfsd_update_cmtime_attr(dst->nf_file, 0);

With the !status check gone, a CLONE that fails before it modifies dst
(for example, with -EOPNOTSUPP on ext4) now updates dst's mtime and ctime
when dst has a timestamp delegation. Can nfsd_clone_file_range() report
whether dst might have been modified, so that nfsd4_clone() updates the
times only in that case?


-- 
Chuck Lever

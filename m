Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438419;
	b=Eopeox0LApC080UfxUnVHyOGAqeXMtpBvcag7AKIMaX8tdu/tYgVV+Iaw3UlYR2/HGwP
	 YtfHhJ70B2tYGRlrgVaJZ0Dww+pL3rKI2cE0yIvNKuVL0I8WToTWJEXEIhI17nj6Th35a
	 +JiMv/HEwym0Z2gTk4NZRwh2n2HLegggos8sfqRkxsikiJQQkR7/sgwysPPdhfWtEQBFj
	 3Nwr2S96gMPse5awkQVgrXuS86s+ExRrr1oiWdxUJ+1PNthmJKEOcN09CvUZQZBlBUq8+
	 N0oTggGHLLfueVpOJWto/HslMWW6OJC8C/4m6RLpafLqYZlfs4rLjRyAY8A/sJYk7yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438419;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=oLeQu7aKzQvjao/Mur7irnFMHpP5+xXo+n2KkMqEGLE=;
	b=f1/9Erm/iI86fuXxvEb3vknWQXqAnVVmwgUmBlmT8tDs+VvtDR/9lY2Uk0SYPtPWzBVi
	 q3khBzINU26Z8O9W+dzHnHOqD7tiOyXueqR/kKIZqYuiE5JufQbeXmZRw8yJAXah22Sxt
	 ttDGSr8VQdp37j+5O0x91ZzGijTpkJ+HleeoT5ALeYN1SLiZeCH+XFjiuvxuUuN26ywaN
	 bR1nGVGXa37zOhHlM1mujmKx7CDwaq3X8H+JHSW82n6ZIQ4EnZyNF4kdLyrj+yqC/ukZb
	 21XtdWCEl86K1ieeyycmljW8lGTwbCrwjdNOpnWZni3lCAqKs16AhPc3yOKMLcYmfGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="M9/zpHKW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A86D4606A321
	for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 16:26:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M9/zpHKW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15F141F00936;
	Wed, 16 Dec 2026 16:26:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438419;
	bh=oLeQu7aKzQvjao/Mur7irnFMHpP5+xXo+n2KkMqEGLE=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=M9/zpHKWdk4NnicapwbXbC3JPbIsLAYyP7ycKiPgH6K4rxxLKMWubucs7IcUjZjdP
	 i75ezn8KEMKgktC2Jwq3WBXSmVbQn/Cj6A/GnZpEUkcawtzsn85bERp/jwWLQsdy+4
	 6XPgs+c49Q53PAot27+9JSIx4kgHd4ve5V4nCjGKEgE4F5FBbRQxTLJIHmbrTt6Ua5
	 Cerold2bd7Zph1WSPsMXbjAieGL9p1UVZDthybEwFCBCCUhnsNXXJrzJ4Mu/zAe8k8
	 34dUdaVnfpc6G/z2mRFZg991hq1bnVtt2M3SOQCE5xw9hrA85aRjOiMeTB6v9Ff5tt
	 BF55wDMuIP0dg==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 66E80F40069;
	Wed, 16 Dec 2026 11:26:58 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Wed, 16 Dec 2026 11:26:58 -0500
X-ME-Sender: <xms:0rsia8oqljljpsGMC7-EUs5KbOB0PQy0b9wPtb5J4Uxq80pGP2MOUA>
    <xme:0rsia9eHKOmUgWfBgI7Deiav218xEmls-rfiBflLqIJ3iT4YeOn0tRKf-tcaFC7BK
    BDu5tynUcEHxktNbqOG3X6fpMTA5HijXnIcXo8RX1AWBFJtZRhH9Jc>
X-ME-Proxy-Cause: dmFkZTEf9Vm8qinbuWnxBO3yX01fb3cEIIl2L3AQzPelZledMIX9k9fpGZbC3XxCocs9/i
    kSp+0UZ4C3IkV22YLwx9/vspGMQ8+kRu3fpazUK7H9eF9i/zExb28OW/Bx5WlS5kNYW/c2
    i0MLfvtbOZ7Uog27ejuSERCZDTGvFnhn08S2g50TEs8vWE348Fb4B9Eg2WakIM3C82lkOE
    XPYVRqFcr8puqbFuFovRQYMvLO9FB4wYDdofcQ/5Pu/VYUGxkASEnyQ6D+sjY0WZoovt7w
    zKZuk73975pVqHGMN9M6MAF+lCQJJapHFe6V/mDKfR17jnQ9We6UGylc+FZmJJqnbqOZbn
    L90H+WZ2XYFtNIG0WUAcHQKgOAzCTI9/ZLwFKbnl6FCxfO1oN9mD0isDk8zHTbyJ16wS3m
    RiDaUpzTomEEhB7DfLsu3RSPDUhYNkxlH4u5q7DZUzcQVP5511weAB77WxS/u4corgyEBB
    Z97R2rwwtYO/A/B0OO3icbDUj17Qv+wB9HZbxrnJMizAUIJiSkWBySK7XCxaG1wkv1UryX
    7UiyLl7nA5wFcCp8n0gFT2qLeqKcsLizP9XkooxLk2Bgq3h26GGRrpWYhf//pUQmKKUf3U
    PisuQGYfKabc8YRJxJKyZbunHTENXopSHmGHqTURdlNMQinO6nFOwoSPqviA
X-ME-Proxy: <xmx:0rsiaw8r-jNeXIk4P3Tj3BhWm3EwxYhyZ553ZMfd7i45WdCm5P8aRw>
    <xmx:0rsiayvt8AwvkvCHbp_xlR2gCxRaDsFutGZt-PbMcUqm7eaGafCQvg>
    <xmx:0rsia8orjA07ypFq8ZX223wPyrBkt99I8nk9BsdMor0808-nxfSIZQ>
    <xmx:0rsia-oe9h5SaseNckMtqnbJ0IHTYWbfgUAotnd1EIUsH6ebnSPd5w>
    <xmx:0rsiaza2DD1TljXmPwmZwJM7qkSVHv_8bzOlFm0mBfh-pcQ75dmpCUuq>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 3EE28780070; Wed, 16 Dec 2026 11:26:58 -0500 (EST)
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
X-ThreadId: AnqAq068veJ-
Date: Wed, 16 Dec 2026 11:25:03 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Dominik Maier" <dmnk@google.com>, "Jeff Layton" <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>,
 linux-nfs@vger.kernel.org, dmnk+artist@google.com
Message-Id: <b986866e-c3f2-4766-ba77-1f73c9897cf8@slotpi15m67>
In-Reply-To: <20261216135204.22245-2-dmnk@google.com>
References: <20261216135204.22245-1-dmnk@google.com>
 <20261216135204.22245-2-dmnk@google.com>
Subject: Re: [PATCH v4 1/2] nfsd: return GDD4_UNAVAIL on permission denial in
 nfsd4_get_dir_delegation()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 16, 2026, Dominik Maier wrote:
> +out_unavail:
>  	/*
>  	 * RFC 8881, section 18.39.3 says:
>  	 *
>  	 * "The server may refuse to grant the delegation. In that case, the
>  	 *  server will return NFS4ERR_DIRDELEG_UNAVAIL."
>  	 *
>  	 * This is sub-optimal, since it means that the server would need to
>  	 * abort compound processing just because the delegation wasn't
>  	 * available. RFC8881bis should change this to allow the server to
>  	 * return NFS4_OK with a non-fatal status of GDD4_UNAVAIL in this
>  	 * situation.
>  	 */

Dominik, thanks for moving this comment.

RFC 8881 18.39.3 describes NFS4_OK with GDD4_UNAVAIL for a client that
already holds a delegation on the directory, and for a server that
will signal when a delegation becomes available. Any other refusal is
NFS4ERR_DIRDELEG_UNAVAIL. NFS4ERR_ACCESS is also a permitted error for
GET_DIR_DELEGATION, but NFS4ERR_PERM is not.

So, after this patch, NFSD takes this exit when the directory open
fails with nfserr_acces or nfserr_perm, but the comment does not cover
a permission failure. Since NFSD behavior departs from RFC 8881, I
would prefer to have clear documentation in the code where NFSD is
non-conformant, with mention of which client needs the deviation.

The Linux NFS client has sent GET_DIR_DELEGATION ahead of GETATTR
since v6.19. Until commit 515af10044f1 ("NFSv4: retry GETATTR if
GET_DIR_DELEGATION failed"), the NFS client did not retry the
GETATTR after NFS4ERR_DIRDELEG_UNAVAIL. So how about:

	/*
	 * RFC 8881, Section 18.39.3 specifies NFS4ERR_DIRDELEG_UNAVAIL
	 * when a server refuses to grant a directory delegation.
	 *
	 * NFSD deviates by returning NFS4_OK with GDD4_UNAVAIL, both
	 * when a delegation is not available and when the user does
	 * not have permission to open the directory. An error status
	 * would end the COMPOUND. Linux NFS clients since v6.19 send
	 * GET_DIR_DELEGATION ahead of GETATTR, and stat(2) fails on
	 * those clients if they do not retry the GETATTR alone.
	 */

If we agree there are no logic changes needed here, then let's settle
on the comment text and I can apply that edit when I apply v4 to
nfsd-testing.

Jeff, perhaps this corner case needs some standards attention? I don't
see that the most recent revision of rfc8881bis has updated this
language.


-- 
Chuck Lever

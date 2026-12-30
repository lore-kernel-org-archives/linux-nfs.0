Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640058;
	b=f4hU4SxA1AjiC9RLMjXYqvulSRvsajMtVcyiyKLFcb63xWdI/Am/YAY/hvWRM+Fv1jtj
	 VnwQ+Xz7IdAuU1az/Biw11s0Oq3HXnjaBg5RM81VxY/UWhx2S6aBsInHU1uoTofk/yxpt
	 2MqQv/elLZ/u5IM72NLQMa7w9fb8Qte9J7lbeqtpxUecbZXVDrjnr67eQ76Y6QRCsncsL
	 g6t3oPwUUWPQ43fPk4f28ihXL1Q9o8eT37wmOF2I8zKP1Nk0NoojIi5ccQ3RuP7buFHPA
	 mA4Zga/6ljzkfHbQsfoRKp2dCklhQE82r4sAAMDJijyvQ56OS8hIcbB09Ae2LKUjv8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640058;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=PuIDF+NseHqH9By3CJZTiKMHWncNT6yhAMtTVW7IYlc=;
	b=FO86rx3BoDN8FE6qS8HM7E+h4Ru71+EJ6mBlxVEt4K0iZa25x+dIOhv33v7Q5OPOrugg
	 WqsgRKxHhggbAaS48Xu3Ljhr4NBC8ZIvmvrZyoNX/US919V1GC9soL1E3tWfeoY39XN1a
	 xLbgIIhFCAXh06766epW6t+KZsbB4GyUSjNqVNEKTuBlE6voYzoHi74RfoVt56Wa0VHmO
	 MoJZxNfJpKQXrFs/l4bhOfeCCEOadDJ0e9WA2o6/eqXPcAaCk59MSJNV3QcwgDERj2SLY
	 EBjbD9rdT4/C8LuOrLTvHf+bVpQG+uc3LSppfAxFlw8jhCVbhp5KT/5RD6QdDKwaS7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GfphBQw+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A72606A31F;
	Wed, 30 Dec 2026 14:14:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GfphBQw+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3F381F000DA;
	Wed, 30 Dec 2026 14:14:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798640058;
	bh=PuIDF+NseHqH9By3CJZTiKMHWncNT6yhAMtTVW7IYlc=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=GfphBQw+RPfBx/6LvjdJ/FtWNcrlJWbhf6nMfWAuwM+DS3IjxFGY5LLk9R7R9cqtC
	 8OLSzUK3eCZwWSoYdmQscX+/ft45nC4jpqgOb4qt/WCLtfz6gJ/+2IXj+4tIjPhKJT
	 0+j6S6ymmmCZXWHTtkK7zVVViV12SkTXWPYKZKMMNX4fu5ac2KfGWlYm2IQbKGlAE7
	 35dBzdt0mOeymOZO3+pjgud9SflsRh5jyMh6RgNYfM/24KshqmtjF2EU2je2YM3If9
	 XmwskdYB2j1PZpxaeo/dpPKJD+/nsAVCj/6i3MhVjcN2x1YKCtsPqxUT56Toxynv2N
	 ulNMrQrCk21Bw==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id CDD84F40068;
	Wed, 30 Dec 2026 09:14:16 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Wed, 30 Dec 2026 09:14:16 -0500
X-ME-Sender: <xms:uBE1a5-aCD7MVuEyiKmIhGhrjaSch_OGz2nYwLdO3bUDNv6nkkeQ_Q>
    <xme:uBE1a4iDt2zAdrpI71o7Sp6lc0torWJn9UwMsku-prImkSvso6sZclv_8PZkbfvBL
    cTjq2-koFRGUc8C8yBWV44qJLVma8yjwxOHUEtz1vC0IxvKIrc6GvUdew>
X-ME-Proxy-Cause: dmFkZTEOztANB4OTm8crWFtxUPYoBidr8xm4cFwZy9t429Srk/kklpZMB22Lc20+WJerCl
    kqwcl8E8ABHk/PVA2Wne/rNvLsFWNIF3YjxzydkvAi1fBLT+kYvSL6E0bEkaJo+fRCdfpV
    847WAELHsKdPJy+b/0xig7UgBXRNGMW7qswGiDWQfZuksra3BSpC4Y57eh0XaymxbAq1Qt
    /VrmzGq50IKgDB2d6pkEP8mTfKLzSdfxOFo17uOy7vY1GBHKM7R6NI6mixpF9/grUIsS4X
    SYOHlenyv0m11TSyuSTauvCKLBpBSruJz9EfVpuD8s1QXSEqSuuDpDpotDUthwmsAHjkLj
    XKmLcS78uZWVPO77eXvGjUSyKMDs2db8y6gB9qLP5n+nMIW7/GuM7z6oWKBrSn+ludGJzE
    1RQJk+CRN8oemnJbmh3IOQVE07xXczeGz/XMhpXwUEoY29dhbup8uqmKu8Y4lYZn0Aq/m+
    cKCXbj+gnb2OPDoTVFovIYdfk0b2Rt4rdk1qDYOHj2p4DZAc/eDkMMXkzKBaJMa9X93GiB
    mLTSrmbHqvl5tWCHQH6exYGn06VmuuanZH23P6mlGJ4JLmMgXMa2SrpU5898I7iyT7eOwA
    +BDRBgbtrPzaPTk6iUBRtQueIaVkH2FkQScuUcafvEOedjcCQiDgKyvZ4I9A
X-ME-Proxy: <xmx:uBE1a2sx9ZymwxBCObg1R8zdHa6RygnzWlGnVgaPElimGZEDXMXd2w>
    <xmx:uBE1a-AMJKpqVHSK28gZD4vg8gaIXtmSuAQbMrjcKJzbLdKOx3dgvw>
    <xmx:uBE1a1aQiHqDNCV5qUzhMhSwYMWAzQpRqTVFz7T_MojYAu1WSicirQ>
    <xmx:uBE1axVup456cBDtewjKsjoPbeHsvU_Ak8H4sd9naHImTxGyEoIlDA>
    <xmx:uBE1a8PsDF36uY8rWUpow7lqfYbYRIP2yG0okR84-my_HKvZuy6QwtJc>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id A679E7839AC; Wed, 30 Dec 2026 09:14:16 -0500 (EST)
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
X-ThreadId: ADPQ-cziyVOc
Date: Wed, 30 Dec 2026 09:13:56 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Ronnie Sahlberg" <ronniesahlberg@gmail.com>, linux-nfs@vger.kernel.org
Cc: "Jeff Layton" <jlayton@kernel.org>,
 "Trond Myklebust" <trondmy@kernel.org>, "Anna Schumaker" <anna@kernel.org>,
 "Paul Moore" <paul@paul-moore.com>, selinux@vger.kernel.org,
 linux-security-module@vger.kernel.org
Message-Id: <4fe6854c-46eb-4f9d-8eb3-2a8e0e0032b1@app.fastmail.com>
In-Reply-To: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
References: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
Subject: Re: [PATCH 00/14] Full Mode Labeled NFS with RPCSEC_GSSv3
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Tue, Dec 29, 2026, at 11:32 AM, Ronnie Sahlberg wrote:
> With Labeled NFS (RFC 7862), a client can store and fetch the security
> labels of files, but the server does not know the label of the process
> making a request. Only the clients enforce the MAC policy.
>
> This series adds the "Full Mode" of RFC 7204: the client asserts the
> label of the calling process with RPCSEC_GSSv3 (RFC 7861), and nfsd acts
> as that subject, so that the server's own policy is enforced as well.
>
>  - 1-8 are the server side: label assertions, acting as the asserted
>    subject, and multi-principal authentication, with which a label is
>    only believed if a trusted host vouches for it.
>  - 9-12 are the client side, with a new mount option, gss3label=.
>  - 13-14 are documentation.
>
> No labels are used by default: the server refuses labels unless
> gss3_label_policy is set, and the client asserts none without the mount
> option. The server only accepts labels with SELinux.
>
> The client and the server can be merged separately. They are posted
> together because neither can be tested in-tree without the other.
>
> The client needs support for version 3 contexts in rpc.gssd and libtirpc,
> posted separately.

Hi Ronnie!

The server work is intriguing. It can proceed with review and merge
once the NFS client maintainers commit to their side, because as you
noted, this work becomes meaningful only when there is at least one
client and one server implementation.

A set of new pynfs tests would be useful too and might count at least
partially as a client implementation, for the purpose of having the
ability to test the server.


> Known limits:
>  - NFSv3 works, but has no file labels.
>  - pNFS and LOCALIO are not used on mounts with gss3label.
>  - Not tested: NFSv4 migration, and refusing labels with Smack.
>
> Tested between two VMs with SELinux on both, NFSv3 and NFSv4.2, on normal
> kernels and earlier versions with KASAN, lockdep and kmemleak.
>
> AI was used to prepare this series, test and review. Claude Opus 5.6.
>
> A follow-up series will add RPCSEC_GSSv3 structured privileges and use
> them for server-to-server copy.


-- 
Chuck Lever

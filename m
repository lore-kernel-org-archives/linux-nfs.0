Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861353;
	b=1UY0invgtENDy16tn9bbDyhSKDXz1PzJJgJk1+q+WbqpgNtL3wJOPWP9gNsauMw1lQCk
	 I+p3DQ2tImr2Ss4qIX2qGzOndX+QeqOCKT90VeP5xUe7+he2vUp+0vAoFPySP9j/nMJfM
	 nS1TrMhZubM9TXWUtYtkJhTix/3Z9DPEOGXuNVGiELlmOgh6V91GSwx94KpMiK3VKseyH
	 vwqUqSAalsmx0FGFoSOM5CEIp8kQsfheqowBLUWv2kIEa9GATqL25RoWPUUZKo2nWQuBI
	 iIpPXHkvQ0EZdTwKnzethxkQ4FiQD48jmdw3JecN9U2SlR8JJ1JTeED2dYK/dSrBe8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861353;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=EVeFnqWv6IDq9wcTuNjAJbFVmQOOc22yfCRcHr6P25U=;
	b=04CBnEIuNR559KuIO+zkkuGdvJj2aEYza1qfx8+u/05ySfL026fcS2qN9IJGJweYNoQJ
	 siqcEKDorkdKodUHhTEDOqD00NloJ9TqB3ESq6Oy16kLL36CA67bPEEuSXxfkIo0wi69+
	 B817c7mF4yfbmSv/ptg7R/tj3aC30uf2ciyY3Bg36Vi8TrbDs+7euE4bMuoOVoxUTS93J
	 2nUQc99afZFpf7zjrtulTxF6FEdUiPs/1aOpQmVuRt9VLCmKIN9Q0zRjlQfCCHEO3/rMI
	 z7o8QLEh9nifLfx2LEYVBNn5xICsfacKxCIA+v5UlMsvFrSSHsk8oTOabSqi+1lMjyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ad0ftGN2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49877606A31A;
	Mon, 21 Dec 2026 13:55:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ad0ftGN2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60E1B1F000D9;
	Mon, 21 Dec 2026 13:55:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797861352;
	bh=EVeFnqWv6IDq9wcTuNjAJbFVmQOOc22yfCRcHr6P25U=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=Ad0ftGN2S/0eygwBkzKkBJWXiX0bEyaYGa3y6iLn0y7daFCfpZ/MLLzY/C0uxQuJG
	 d0NqjgjWGLE0E3Ufi/hJk8Hn0x1zwUMBcHFo227EBMU22Uw40J5D16KllpXpxCrE0v
	 DQ+Rg8HTSf7t3Rutv6uq35+WwxtZlIlwiHNKX6rr0l8FnEOrlDWR/+WFBri81HaL6W
	 lr8uj7Vcw8I/uvTPSEDUpkx+YvEusrXzQlEcX4H/Zekzd2tlXucTXMnru2gMboJSrQ
	 jCp8Gl5jQSy7fhrP6FQFwsbeDnHf2gZnfSRCvkqrttAQFfEmIl234Lu8UpvWO/P1NM
	 c67iFIkhgLuLg==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id AF3FFF40066;
	Mon, 21 Dec 2026 08:55:51 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Mon, 21 Dec 2026 08:55:51 -0500
X-ME-Sender: <xms:5y8pa22WLI8geIDfG1OCbLI3GxWBXM53mG0DkZxSqAbTPmXJcyG_rA>
    <xme:5y8paz7OLBNxJeNFZz3gYQssC8v7X9fDkWNR0qMKrbluXh3bwmz4STLk9ZykwxIuW
    nBFip-VfklzidXr3N9Bv_nljchrl-4Dge8AOy3fIHNDpcMwMg5We8-w>
X-ME-Proxy-Cause: dmFkZTGgCcT3xxL+UFTMgSUJiZ+fKAxbiWi5jYbmsO74LUOTn5Pno4ZYFCg7SXyFO92dXN
    HGOg8vdqUa0lKrfnxB0V6RjiGql4Rl489eRAyAOQvqIjSL065xOTDeNqb6QrYBayTMs90a
    iSO8aDudtNd3Zc3iKeux4Zo94un/ScGIzPHHP25G67XvAPPiGOjI5aYp52TCsGWS/fCIs2
    6IK8X/blF8O5oW+KFMv7XVhL58qKT8APx+lG1p+rscmwIpqtv3lxg/NQehVR9r0LqIb+VN
    L6l/4cJXP4uQeY8wS5yZNxiPJkhNarYBKBkcchO2udOKRaHXrkKeZxLVxPNdrbG3HKwYNN
    dEZbWDZtMMzwGV2ZhHqTdWXiIhhGqyJ9ibIcJJqxNccRdtMOIcp82u1Muex/n77uhK+OQV
    mz2ThXjEsW2p/hoU5DOIQMSZAMzaWoWP5Hy04mWXQIfYcJ25LIgnohpfcavtVFUOgpja1y
    GKNZbHRFy2J6eYNAnRrRXaJzZ2u1u9L8DYlePhT0uKELq1FiEfcZQH4EZWf6QDcJS0qK30
    Hnc4gf0yb8BpsduWW6wuLMWbJnfzu7FpovX1V8sl46SrDnECN8TkuxkmyXOsOQv9IkA3BF
    u1SkGpicku5mb16tyygFiL8ZB3sYEOxdzxNM/3bQEaoRG3v5v2bmSIIpGkFw
X-ME-Proxy: <xmx:5y8pa5dwpf-Lf8_jeEDXnx4czKYSwUYwRL78QPdv5gZ-GSP0h-_pqQ>
    <xmx:5y8pa_JQwz29wdmPyAtBQrmG1JlrQyvZoP6EZM0Nyr6-7q7d_xEAyQ>
    <xmx:5y8pa5vsoFebajo367qh--55AxpEDN3FfU9uaRD9AfC9RkMdupjHBw>
    <xmx:5y8pa5Zd34Gql1adCoCafRU2TirFcexBuFBK2Q3OVVk56vFFR2LWvA>
    <xmx:5y8pax3vZgZT_2X2cb-gp7bzWA9sj_cBQdIZtkL8KogqcBpDRGuevM3G>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 797B6780075; Mon, 21 Dec 2026 08:55:51 -0500 (EST)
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
X-ThreadId: AtPiKpnLDvzk
Date: Mon, 21 Dec 2026 08:55:31 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Showta Ishizaki" <zakinko@snowrabbit.org>, linux-nfs@vger.kernel.org,
 linux-fsdevel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, "Jeff Layton" <jlayton@kernel.org>,
 NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>,
 "Christian Brauner" <brauner@kernel.org>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>,
 "Trond Myklebust" <trondmy@kernel.org>, "Anna Schumaker" <anna@kernel.org>,
 "Andreas Gruenbacher" <agruenba@redhat.com>,
 "J. Bruce Fields" <bfields@fieldses.org>, "Christoph Hellwig" <hch@lst.de>,
 "Mike Snitzer" <snitzer@kernel.org>
Message-Id: <d3ad0ac5-5666-4475-9a4c-c5a04ef0e6f9@app.fastmail.com>
In-Reply-To: <20261221112732.23296-1-zakinko@snowrabbit.org>
References: <20261221112732.23296-1-zakinko@snowrabbit.org>
Subject: Re: [RFC PATCH v2 0/3] NFSv4 ACLs between filesystems and nfsd
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Mon, Dec 21, 2026, at 6:27 AM, Showta Ishizaki wrote:
> This version fixes what sashiko found in v1. The question Chuck raised
> is still open: Mike Snitzer's series did something similar in February,
> and Christoph NAK'd it. I replied on the v1 thread with how this series
> differs, and I would still be glad to hear whether it is the wrong
> direction.

IIUC Christoph's objection was not about the code. It was that the
kernel shouldn't be in the business of handling NFSv4 ACLs at all.

So that needs to be resolved before we can consider any kind of
NFSv4 ACL support outside of the in-kernel NFS client and server.
Nothing in this series addresses that issue, AFAICT.


-- 
Chuck Lever

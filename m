Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798300657;
	b=C4WOTlc4wLHLzKdY0pAybP+rrTGeoTb9dKP2Q1HYVFTtr7y/3+PK8Zkwr7DnH1Xl2had
	 tpC3m7hyHBo/4QoAbGCcNjoWrx3dSL1yWzoiUwXRHX51m8RPkH6g7WRciGXP5hqq2KIou
	 jGSPPgaj9MgcK3/+1PNr1b29n6ua0zXrpPN3UCyht6DerpNqY9xynh+UeyxI/K8Ls1AeE
	 QXTgBEYeIJw9+/myUFYzEOd+qJXvmQHy/Qs+45Gmpvem4qiulolIJBIiCJr05Nr8jVOhZ
	 zqmzM6cf30C78AH6qciMgRRXLE0UClkaIltq4mtr/6mf0oww8wNpYEmzyVKlz/M9t4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798300657;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=X0LybZIokSE3dm63v5/ngPEb5l78z9fPGZzV7YV4tZw=;
	b=rgK4w2LuXr/0nczZcsSv8g+Z8Fd7BAomzWTPI0wKbnjZ54YsVH4nJMJU1fI03bJse811
	 6bMhbWHQZ1LNS5EfHyj7QbBX7HiDR0F74VyMQ1C+6AQH0vYXKWQvKOEnwbNToufs0bM98
	 ACVD9189gfdORtEIuvGKb7lIz983qeogjdr8YSVEkxRehIyS/sHxnajB201XHvSOrrIDV
	 koPHogAIOB/yBNatnhF5qlAUCUHzhAzCizn241OxneWpjLlvDnGdMENyfD2vGQoyEQics
	 oVqDjcbz6WqrZMEXIE+OIEDwgVu88rfw9SXNQbXieZ3En2F05owBAky7gmlWwP0EGNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJjqd18d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E2D3606A31A
	for <linux-nfs@vger.kernel.org>; Sat, 26 Dec 2026 15:57:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJjqd18d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85DF71F000DB;
	Sat, 26 Dec 2026 15:57:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798300656;
	bh=X0LybZIokSE3dm63v5/ngPEb5l78z9fPGZzV7YV4tZw=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=CJjqd18dxGijw3zsFEjU3pjzKLYUPS6coKYqjh5l+lLmtpH3+lxVyKhhDPIgqwRSx
	 MFpUc1Oql3YhliWjS69Q7DnPBseQTj+3OIyScsBIss1pAgq5KV2nzmcan3oWijew/9
	 BIhoZLCfjGxZQuo4i+K6cT7G5dkOPs09tw2nO/9fkDdXKHBGDBr0WfFD406pkYm8JV
	 tNUlHChyqWrDl5/qZSvD8I9aPe62ApymQazAyS5QfmcHIl2lHr1Nzlv3DPgBj4BjE9
	 ILusOEawbm2DvP8YSQ28PCCgxmtyMBw0h1ddtmHY0eQVOtLt3oFRwD1Kk7ZUF0fYoY
	 xT3bXWSlletcQ==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id C989CF40066;
	Sat, 26 Dec 2026 10:57:35 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Sat, 26 Dec 2026 10:57:35 -0500
X-ME-Sender: <xms:7-Mva782k6hiO9ToaK7LZUIXD7evOuiBlFkWFsgb2YQqbegpU1cf2Q>
    <xme:7-Mvayi9gP_tCDW31iVI0i2E2SffDHrwP3UWFUcPc1GAE_HeKKy50tvN9rWv-6wFu
    rDUtVF_W8L2ibCa5oN7N7_7ZtnvECddO4TbOVxt7v1hmDpKST-YbsB_>
X-ME-Proxy-Cause: dmFkZTGKtBeIDxn2U8j4OoiptZvheOraZvwhyhXG4BeKXbiN1A5uu4N5HDdxXgtO5oN4aM
    aR0bU0UDXU5Vpi+ZMFS4Lyz3OAbP6ORYouT1B1q4hGQzWh5Q8VxwxYK17/NjF3vJeuV6n+
    P1ynLI4T/I4oTTiqx26mt5mNPsbXtNt+H5xtUjU7dsdlPNXpY+kLVKR2NsSrmToJ7XBell
    9l5hCJ5US4+LQyDF5fGp+7/YC2QgpElq+sNy6IEWHe3c0vDA33ABKX+Q3G11TO2iO6c+Rx
    HoG4TZBNYjdEWC+aD01VutTeojqS4/+OXvrHMyGhgLUCrmdRBnxHSvxbgePO4gdi4vjfOK
    Ux6zMsqzDUi0PSrjbAktLW1wIhDk3Bfje6Mm4b/HUgjG8z2z3QjZsmk4Llo2gCMSZvbY1X
    Q3nKLK61ipXLDU5fypYrERO2dodbVmsY6lAO6qBP7LhVFkFq4oNdh9VXJJ0odQGjAmwaJ3
    2gH7OEoZnJXLGDazlg0VbsdQvRNafu0ElwJfpVXqYqAZ7XMEbAUynLSRQOHFMD0LPJaoeJ
    R82OG42x2NCwlYKO1E658nOVlpR+uMTy8J1+SP58NkGr2mxdWavQ2Wyi2bzD3AOYllBb7v
    GiRtnXr56oU852+/mFW4gNt6FuMCjn3+zMnq3ldA1U+EhmLeBeJ9hqjQMvPA
X-ME-Proxy: <xmx:7-Mva7LQj2kY-eLx-L_Rvo1dHMwKHh4jt1xF33DSPoiGDF-qCQVQMg>
    <xmx:7-Mva1I_1sBjgQjMMC37-VBd-dxlkhAd-wk_UoQivJQBSFhleua4vA>
    <xmx:7-Mva-gKdaeOhWo46AIqAIX5o2vD_n1ec7z1vzAfezzcls1oM0BT9A>
    <xmx:7-Mva3Ml9HTHMiwaBmAsK3Nc_wcQ2ANxSWYRA2dBDe7ztCgkmvkGuw>
    <xmx:7-MvaxoGGO-r4uICDyXMvYiqmzEiOVUjEtSS_-VtpFfUjMb4CSQ5Cn4s>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id AB39F78101A; Sat, 26 Dec 2026 10:57:35 -0500 (EST)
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
X-ThreadId: A76Lf7sXhiFN
Date: Sat, 26 Dec 2026 10:57:15 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Sasha Levin" <sashal@kernel.org>, "Greg KH" <greg@kroah.com>,
 "Mike Snitzer" <snitzer@kernel.org>
Cc: stable@vger.kernel.org, linux-nfs@vger.kernel.org,
 "Jeff Layton" <jlayton@kernel.org>, NeilBrown <neil@brown.name>,
 "Olga Kornievskaia" <okorniev@redhat.com>, "Dai Ngo" <Dai.Ngo@oracle.com>,
 "Tom Talpey" <tom@talpey.com>
Message-Id: <c35d24ab-73c2-44be-b764-e7bcca4b2ff8@app.fastmail.com>
In-Reply-To: <2026-12-24-1-daily-reply-0006@kernel.org>
References: <5d95ddc2-2a4e-486a-ac36-42d532b426b4@app.fastmail.com>
 <2026-12-24-1-daily-reply-0006@kernel.org>
Subject: Re: [PATCH 6.6.y 6.12.y 6.18.y] NFSD: Fix a dentry reference leak in
 nfsd_unlink()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, Dec 24, 2026, at 4:51 PM, Sasha Levin wrote:
> On Wed, Dec 23, 2026 at 09:48:46AM -0500, Chuck Lever wrote:
>> Hi Greg, where do we stand with this?
>>
>> Applying those seven patches to v6.18 might work, but the older two
>> LTS kernels should get Mike's surgical fix, IMO.
>
> Queued Mike's fix for 6.18, 6.12 and 6.6, thanks.

Thank you, Sasha!


-- 
Chuck Lever

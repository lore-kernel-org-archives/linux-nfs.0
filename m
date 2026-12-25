Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798228140;
	b=0C9bHIkb3uICOzkDlgNJQnnKZD3NvF5MjuIMOiL+splbi2ocF8n3a1UopArA004fhAmY
	 od4uMv8okaeEEvlcgg2QEC6UTCqc7Jss8d3IaH+UuhpbiCrivnT+p9fDT1nb1cJq/XBjt
	 pwsp7XCC7ueodbOpbhu9MRDKJdX+s+RM7u4XFT2R13UL4wuxGL3GjaFixW8KSGAyig8uc
	 DdbMbHkOAdw53JotBAiyaAW/GYFfStB99OKKOWVDFn1f8LKugTwKP6GMZr0r3sreONcpS
	 757ogJcurjD5SZfpIogQMBRukiPoDBx3QsBT4rFzNXP5OTx1/cBaJ80TEtTskv8KU9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798228140;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=QDA6iHj7Nv2sW1cuqnp28jlgE9whNS6H1NxUYE0rYVw=;
	b=MmV7RHP6kjRzL/uQix/4kFTlnwBtliaiO89bd0E2kHyze0ZBXILxz9c7x0pri0L/EORX
	 X8xxoKBXM+IJ194RTNIsPZKrvHfpiuk17K1Jxt9WPBwftsBpGBvywExB9sORtOLHX4YN8
	 vjoKZVimCQ3gnOycCZy4CFey39nwL9ty/K4DGw5cTZjWaxRq8etkyMd3ysaaWOudVVJ1A
	 3VqseszLUp3+Ok5gLkUqD5Dpl6tBryGJ+C2FWBf2K6uFxqRgvj/41pkZnlLTLxNBPNS/h
	 lnOpRFiHyXrxxHQYj6uhuX2s/bqYQ+ZYEoLWHw33/IzEuE4oSxRGGNrFlv9gvf7tJSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ux4cpD0g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67262606A31F;
	Fri, 25 Dec 2026 19:49:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ux4cpD0g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C261B1F000DB;
	Fri, 25 Dec 2026 19:48:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798228140;
	bh=QDA6iHj7Nv2sW1cuqnp28jlgE9whNS6H1NxUYE0rYVw=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=Ux4cpD0g9ZVDM6gNW7Jbq5uEauUrG9T5fmngZKDPHBXMMe110Rvkzm+yN4Cx4MguL
	 RO69D3EFrecFlfKXLPPaIfYzXTt+Cq5kxRekntbOiITJvGagnjU1nR36tb8Qz915QK
	 yawy6jULzCJAXaBkn95Bfv7HBM6ryypfUoblxJP6QsFhMmPXQLZhUjV7yRlyVlfK9x
	 AYzRcffmeVIGZP02ihlr3JRNxnwBUXJ34G5iguMOiyOP77BlhnnvkVt5CS5InKdRHk
	 n6+N3MT+/97HQUwh6r8FFhHq2AVASwNursWW+uAlNcJg7+8q8sAeGJfQynLeEKq/wI
	 E1Wu6wtVXMsAg==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 01208F40066;
	Fri, 25 Dec 2026 14:48:58 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Fri, 25 Dec 2026 14:48:59 -0500
X-ME-Sender: <xms:qsgua2xU1LUp2HnIzp8vOvwenFl9Ghh313WMR5YrR-3ezrmvsVbj8Q>
    <xme:qsgua9HNX4ZoH-wBduoMawRx5m0boyugDKJTWhKN2fJQpeowOYmOkyaOrIyHrAT4b
    nflxwbGmzrDhLX9Wj4UFE-llmK_G346NsYi0XnGEOiAOV1Px2y2U3I>
X-ME-Proxy-Cause: dmFkZTEYsA2N1ZXRnF4IcoFpCz6gXS0COchAn8n6cHW7LGsK6RVird+zzx3GRatPRklTOH
    XFC5+CzAsZa+3PLQtdwhgePLSK+LLMH0V3+yjdN/9x+cOaCG/hweYXApNVPa0u2l1Q8YXA
    Ieclms2fPrkTRbE3JgyIWgntbT64L+D5mr8CmUb8JDnEbEf/SoWhgrSKDGyiHIW2Lb8S66
    SlFPJCZxmughBYpr489kF+Wjnv8QRG/BvtKwTb6GTUZhwyW/qcD+61WlXyptrKJZE2Elnp
    6aAX6IMXP473ozFC0JEVsvtn/sLmfnXjr8vQX9mirzl0Vpv/r6eklk8mPm83Us88Rz25AF
    GZC5nRtiwXGan/x0xC4XdKP5ByXvMwcHjmWMAvjva1yAsO1AWJZwP0+G3yzbwPk+Gh2t8y
    WB76NGzSSFnxlo0Zk8uP3CTt9/idRlTG5KnRyjEz7XIVJT2MoXkI0RF8KqInx3zCW5okvV
    pEaYqsTzv7qru5Bb67ww/SYYdTmP5W/ManJetpZLEHIJI8PQXGf5hyMQcTU5kg6ScebheG
    GcCwhlpjYKN8DvQ1+JT1q5DQbPNEdI5iFPKxwMYodwiifaLU6lEIXp7PawsGzKGXaFNkSG
    ihMqF5EVU1VQTzAYVYJkd0dk8D1QARvkTzkasLni6IoI4/dXJQsNVGBklhIw
X-ME-Proxy: <xmx:qsgua8IxliZ2F_tOV9SNXXKLU_i780XHNNeOg8jsMWCbCGjcq1_kDg>
    <xmx:qsgua7u6nReKCDxJ5pEJMJAcqEkQ-BGksDmgW_h4U3_aryUltdGPFg>
    <xmx:qsguaxAXzPQbXdj6Zya3u8uA26ElhRZ_-ZP3tZchq1Fip_3847sv9w>
    <xmx:qsgua76xPvs6E46KAXbjIlHSx4EkyW04fUcWFpM4UWAlOQD26IWOzg>
    <xmx:qsguaxDzRS-4s08sGhsKEqpOur-TMwC36k1TcDum35AlDTF_zIpVfdc0>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id CE883780712; Fri, 25 Dec 2026 14:48:58 -0500 (EST)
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
X-ThreadId: AmTNEB5sg7fV
Date: Fri, 25 Dec 2026 14:48:33 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Salvatore Bonaccorso" <carnil@debian.org>,
 "Trond Myklebust" <trondmy@kernel.org>, "Anna Schumaker" <anna@kernel.org>
Cc: "Avi Weiss" <thnkslprpt@gmail.com>, "Jeff Layton" <jlayton@kernel.org>,
 NeilBrown <neil@brown.name>,
 "Benjamin Coddington" <bcodding@hammerspace.com>,
 "Steve Dickson" <steved@redhat.com>,
 "Linux kernel -stable discussions" <stable@vger.kernel.org>,
 "Linux kernel regressions" <regressions@lists.linux.dev>,
 linux-nfs@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <a4d63e3a-1e93-49e5-925f-4a3d7b2cd23c@slotpi15m67>
In-Reply-To: <ayadDbOGggKFTKqj@eldamar.lan>
References: <ayadDbOGggKFTKqj@eldamar.lan>
Subject: Re: [regression] After backport of 702d55edc017 ("SUNRPC: wake poll waiters
 when an empty pipe is unlinked") to at least 6.12.y and earlier:
 "nfsdcld[718]: cld_pipe_read_msg: pipe read failed: Broken pipe" log spam
 when nfsd shutdown
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Sat, Dec 19, 2026 at 04:04:45PM +0100, Salvatore Bonaccorso wrote:
> This possibly could be fixed as well in nfs-utils, as per report in
> https://lore.kernel.org/linux-nfs/18b45da6abb51186d62cc0f8fb559fe8fa2bd0d2.1795106790.git.bcodding@hammerspace.com/
> but is at least percieved as regression from the above commit.
>
> Should it be fixed in nfs-utils or is reporting this a regression the
> right thing?

nfs-utils needs the fix, and reporting a kernel regression is also
right. A kernel change made an existing nfs-utils misbehave. I count
that as a kernel regression regardless of where the bug is.

The posting of 702d55edc017 does not mention any daemon that needs the
wakeup. Its only test is epoll_wait() on an empty pipe under QEMU. I
think 702d55edc017 should be reverted in mainline and in the stable
trees that picked it up.

Anna, Trond, would one of you send the revert when you are back? The
spin lasts only while nfsd is stopped, so I don't think the revert
has to happen over the holidays.


-- 
Chuck Lever
